from pathlib import Path
import tarfile,zipfile,json,hashlib,re
base=Path('.oma/current-check/join-v1/r3/R3ClassificationAndHighTransfer.tar.xz')
hi=Path('.oma/current-check/automation-resume/pass-383-sbAkHN/proof/fork/high-even/sources.zip')
sha=lambda b:hashlib.sha256(b).hexdigest()
with tarfile.open(base) as t, zipfile.ZipFile(hi) as z:
 h={Path(p).stem:z.read(p) for p in z.namelist() if p.startswith('src/') and p.endswith('.lean')}
 odd={n:t.extractfile(f).read() for n,f in [l.split('\t') for l in t.extractfile('odd-and-classes.tsv').read().decode().splitlines()]}
 highroot=h['Erdos1052OddExponentStructure'].decode()
 common=set(odd)&set(h)
 data={'original_registered_modules':len(odd),'canonical_high_modules':len(h),'same_named_modules':len(common),'byte_identical':sorted(n for n in common if h[n]==odd[n]),'differing_same_named':{n:[sha(odd[n]),sha(h[n])] for n in sorted(common) if h[n]!=odd[n]},'only_registered':sorted(set(odd)-set(h)),'source_which_imports_legacy_roots':{}}
 for n,v in odd.items():
  m=[m for m in re.findall(r'^import (\S+)',v.decode(),re.M) if m in ('Base','Count')]
  if m:data['source_which_imports_legacy_roots'][n]=m
 b=odd['Base'].decode().splitlines(); assert b[23:]==highroot.splitlines()[37:2049]
 data['Base_tail']={'legacy_first':24,'high_first':38,'identical_lines':len(b)-23}

 def publics(source):
  t=re.sub(r'/-.*?-/','',source.decode(),flags=re.S)
  scopes=[];decl=set()
  for line in t.splitlines():
   line=line.split('--')[0].strip()
   if not line: continue
   match=re.match(r'namespace\s+([^\s]+)',line)
   if match:scopes.append(match[1]);continue
   if re.match(r'(?:noncomputable\s+)?section(?: |$)',line):scopes.append('');continue
   if re.match(r'end(?: |$)',line):
    if scopes:scopes.pop()
    continue
   match=re.match(r'(?:@\[[^\]]+\]\s*)*(?:(?:noncomputable|protected)\s+)*(?:def|abbrev|theorem|lemma|structure|inductive)\s+([^\s\(:{]+)',line)
   if match:decl.add('.'.join([x for x in scopes if x]+[match[1]]))
  return decl
 direct={}
 for n,src in h.items():
  for k in publics(src):
   direct.setdefault(k,[]).append(n)
 overlaps={}
 for n,src in odd.items():
  if n in common:continue
  hit={k:direct[k] for k in publics(src) if k in direct}
  if hit:overlaps[n]=hit
 data['independently_named_source_overlaps_lexical']=overlaps

 print(json.dumps(data,indent=2))
