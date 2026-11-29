"""Keep a process group tied to the lifetime of its scheduled supervisor."""
import os
import signal
import subprocess
import sys

def main():
    parent=int(sys.argv[1])
    if os.getpid()!=os.getpgrp():
        raise RuntimeError('A replay guard must run in its own process group')
    def stop(_signum=None,_frame=None):
        # This process, the coordinator and its compiler/kernel children share this group.
        os.killpg(os.getpgrp(),signal.SIGKILL)
    signal.signal(signal.SIGTERM,stop)
    signal.signal(signal.SIGHUP,stop)
    if os.getppid()!=parent:return 125
    child=subprocess.Popen(sys.argv[2:])
    while True:
        if os.getppid()!=parent:stop()
        try:
            rc=child.wait(timeout=.25)
            return rc if rc>=0 else 128-rc
        except subprocess.TimeoutExpired:
            continue

if __name__=='__main__':raise SystemExit(main())
