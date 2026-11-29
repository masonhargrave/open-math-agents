"""Integration tests use temporary subprocess stubs and a fake Git API. They do no Lean work or GitHub writes."""
import argparse
from contextlib import redirect_stderr
from datetime import timedelta
from io import StringIO
import json
from pathlib import Path
import tempfile
import os, signal, shutil, subprocess, sys, time
import unittest
from unittest.mock import patch
import high_even_pass as hp
import replay_lease as rl

class PortableTests(unittest.TestCase):
    def test_previous_defaults_and_explicit_budgets(self):
        a=hp.options(['--work','/tmp/w','--branch','joint-47'])
        self.assertEqual((a.jobs,a.soft_seconds,a.max_modules),(1,300,2))
        a=hp.options(['--work','/tmp/w','--full-replay'])
        self.assertEqual((a.jobs,a.soft_seconds,a.max_modules),(3,7200,444))
        a=hp.options(['--work','/tmp/w','--jobs','1','--max-modules','1','--soft-seconds','5','--target','A','--target','B','--reserve','C'])
        self.assertEqual((a.jobs,a.soft_seconds,a.target,a.reserve),(1,5,['A','B'],['C']))
        with self.assertRaises(SystemExit),redirect_stderr(StringIO()):hp.options(['--work','/tmp/w','--jobs','2','--branch','joint-47'])

    def test_target_closure(self):
        m={'modules':{'A':{'imports':['B','C']},'B':{'imports':['D']},'C':{'imports':[]},'D':{'imports':[]}},'targets':['A']}
        self.assertEqual(hp.wanted_modules(m,['A'],['C'],{'D'}),{'A','B'})
        with self.assertRaisesRegex(ValueError,'Unregistered'):hp.wanted_modules(m,['Z'],[],{})

    def test_lease_overlap_expiry_and_honest_release(self):
        t=rl.utc()
        x,_=rl.transition({},'acquire','alpha','high-even-scoped',['A'],t)
        self.assertEqual(rl.transition(x,'acquire','beta',rl.FULL,[],t)[1],'alpha')
        self.assertEqual(rl.transition(x,'acquire','beta','high-even-scoped',['A'],t)[1],'alpha')
        two,_=rl.transition(x,'acquire','beta','high-even-scoped',['B'],t)
        self.assertEqual(rl.transition(two,'release','alpha','high-even-scoped',['A'],t)[0]['run_id'],'beta')
        self.assertEqual(rl.transition(two,'release','wrong',rl.FULL,[],t),(None,None))
        self.assertEqual(rl.transition(x,'acquire','alpha','high-even-scoped',['A'],t)[1],'alpha')
        nxt,_=rl.transition(x,'acquire','next',rl.FULL,[],t+timedelta(minutes=13))
        self.assertEqual(nxt['run_id'],'next')
        with self.assertRaisesRegex(RuntimeError,'expired'):rl.transition(nxt,'renew','alpha','high-even-scoped',['A'],t+timedelta(minutes=14))

    def test_argument_routing(self):
        with tempfile.TemporaryDirectory() as d, patch.object(hp,'sequential') as s,patch.object(hp,'parallel_pass') as p:
            hp.main(['--work',d,'--restore-only','--branch','joint-47'])
            self.assertTrue(s.call_args.args[0].restore_only);p.assert_not_called()
            hp.main(['--work',d,'--restore-only'])
            self.assertTrue(p.call_args.args[0].restore_only)

    def test_active_coordinator_guard(self):
        with tempfile.TemporaryDirectory() as d:
            w=Path(d)
            with (w/'coordinator.lock').open('a') as existing:
                hp.fcntl.flock(existing,hp.fcntl.LOCK_EX|hp.fcntl.LOCK_NB)
                with self.assertRaisesRegex(RuntimeError,'existing coordinator'),hp.invocation_lock(w):pass

    def test_fork_conflict_ends_before_any_restore(self):
        import zipfile
        with tempfile.TemporaryDirectory() as d:
            work=Path(d); folder=work/'fork/high-even';(folder/'cache').mkdir(parents=True)
            (folder/'cache/index.json').write_text('{"modules":{}}')
            with zipfile.ZipFile(folder/'sources.zip','w') as z:z.writestr('audit/manifest.json','{"modules":{"A":{"imports":[]}},"targets":["A"]}')
            opts=hp.options(['--work',d])
            with patch.object(hp,'head',return_value=('commit','tree')),patch.object(hp,'fetch'),patch.object(rl.Lease,'change',return_value='prior') as lease,patch.object(hp,'unpack') as unpack:
                hp.parallel_pass(opts);unpack.assert_not_called();lease.assert_called_once_with('acquire')

    def test_restore_checks_pinned_canonical_before_using_immutable_sibling(self):
        import hashlib
        with tempfile.TemporaryDirectory() as d:
            w=Path(d);copy=w/'f';src=w/'src'; info={'identity':'ok','blobs':{},'modules':{'A':{}}}
            primary=copy/'high-even/cache';primary.mkdir(parents=True);(primary/'index.json').write_text(json.dumps(info))
            snapshots=copy/'high-even/snapshots';snapshots.mkdir()
            accepted={'identity':'ok','modules':{'A':{},'B':{}},'blobs':{}}
            unrelated={'identity':'other','modules':{'Q':{}},'blobs':{}}
            entries=[]
            for o in [accepted,unrelated]:
                raw=json.dumps(o).encode(); dest=snapshots/(hashlib.sha256(raw).hexdigest()+'.json');dest.write_bytes(raw);entries.append(str(dest.relative_to(copy)))
            def emulate(cmd):
                self.assertTrue(str(cmd[1]).endswith('merge_checkpoint.py'))
                incoming=Path(cmd[cmd.index('--incoming')+1]);candidate=json.loads((incoming/'index.json').read_text())
                self.assertEqual(candidate['identity'],'ok');self.assertEqual(set(candidate['modules']),{'A','B'})
                (Path(cmd[cmd.index('--cache')+1])/'index.json').write_text(json.dumps(candidate))
            with patch.object(hp,'inventory',return_value=entries),patch.object(hp,'fetch'),patch.object(hp,'command',side_effect=emulate) as cmd:
                new=hp.restore_cache(w,copy,'pinned',src,info,w,w/'unused')
            self.assertEqual(set(json.loads((new/'index.json').read_text())['modules']),{'A','B'})
            self.assertEqual(cmd.call_count,1)

    def test_hard_kill_closes_coordinator_and_its_grandchild(self):
        guard=Path(hp.__file__).with_name('replay_process_guard.py')
        with tempfile.TemporaryDirectory() as d:
            w=Path(d); child=w/'worker.py';sup=w/'supervisor.py'
            child.write_text("import os,sys,subprocess,time,pathlib\ng=subprocess.Popen([sys.executable,'-c','import time;time.sleep(20)']);pathlib.Path(sys.argv[1]).write_text(str(os.getpid())+' '+str(g.pid));time.sleep(20)\n")
            sup.write_text("import os,sys,subprocess,time,pathlib\ng=subprocess.Popen([sys.executable,sys.argv[1],str(os.getpid()),sys.executable,sys.argv[2],sys.argv[3]],start_new_session=True);pathlib.Path(sys.argv[4]).write_text(str(g.pid));time.sleep(20)\n")
            s=subprocess.Popen([sys.executable,sup,guard,child,w/'ready',w/'group'])
            def live(pid):
                try:return Path('/proc',str(pid),'stat').read_text().split(') ',1)[1][0]!='Z'
                except FileNotFoundError:return False
            try:
                until=time.monotonic()+6
                while not (w/'ready').exists() and time.monotonic()<until:time.sleep(.05)
                children=list(map(int,(w/'ready').read_text().split()))
                self.assertTrue(all(live(pid) for pid in children))
                s.kill();s.wait()
                until=time.monotonic()+4
                while any(live(pid) for pid in children) and time.monotonic()<until:time.sleep(.05)
                self.assertFalse(any(live(pid) for pid in children))
            finally:
                if s.poll() is None:s.kill();s.wait()
                if (w/'group').is_file():
                    try:os.killpg(int((w/'group').read_text()),signal.SIGKILL)
                    except ProcessLookupError:pass

    def test_supervisor_forwards_flags_and_drains(self):
        with tempfile.TemporaryDirectory() as d:
            w=Path(d);tools=w/'tools';tools.mkdir()
            # Minimal subprocesses validate the public argument interface and marker ordering.
            (tools/'parallel_high_even.py').write_text("import sys,pathlib,json\np=pathlib.Path(sys.argv[sys.argv.index('--work')+1]);(p/'worker-argv.json').write_text(json.dumps(sys.argv[1:]))\n")
            (tools/'checkpoint_pump.py').write_text("import sys,pathlib,time,json\nmarker=pathlib.Path(sys.argv[sys.argv.index('--producer-done')+1]);\nfor i in range(150):\n if marker.exists():break\n time.sleep(.02)\nassert marker.exists()\n(marker.parent/'drained').touch()\n")
            (tools/'publish_parallel.py').touch()
            shutil.copy2(Path(hp.__file__).with_name('replay_process_guard.py'), tools/'replay_process_guard.py')
            a=hp.options(['--work',d,'--run-id','demo','--target','A','--reserve','C','--max-modules','1'])
            with patch.object(hp,'TOOLS',tools):hp.launch(a,w,w/'source',w,w/'unexecuted-lean',b'{}',lambda:None)
            argv=json.loads((w/'worker-argv.json').read_text())
            self.assertEqual(argv[argv.index('--target')+1],'A');self.assertEqual(argv[argv.index('--reserve')+1],'C')
            self.assertTrue((w/'runs/demo/drained').is_file())
if __name__=='__main__':unittest.main(verbosity=2)
