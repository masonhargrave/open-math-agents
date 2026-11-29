from pathlib import Path
w=Path(__file__).resolve().parent;source=(w/'artifacts/OddRegisteredCandidate.lean').read_text()
start=source.rindex('namespace OMA.CompactOdd.Slim.Content.Shallow\nopen OMA.CompactOdd.AllRoots\n')
root=source[:start];opts='set_option maxRecDepth 100000 in\nset_option maxHeartbeats 4000000 in\n';flip='set_option maxHeartbeats 4000000 in\nset_option maxRecDepth 100000 in\n'
for d in ['def primeRows','theorem checkedPrimeRows','theorem checkedEdges']:root=root.replace(opts+d,d)
root=root.replace(flip+'theorem from_finite_intervals','theorem from_finite_intervals')
root+='namespace OMA.CompactOdd.Slim.Content.Shallow\nopen OMA.CompactOdd.AllRoots\n'
for name,f,n,d in [('primesCert','primePoolCheck',513,5),('edgesCert','relationCheck',701,5),('nodesCert','checkCache',701,7),('hintsCert','allowed',769,7),('coverageCert','data.covered',348,8),('shapeCert','form',348,5),('treeCert','classifiedAt',978,9)]:
 root+=f'set_option maxRecDepth 100000 in\nset_option maxHeartbeats 0 in\ntheorem {name} : interval {f} {n} 0=true := by\n  iterate {d} all_goals apply interval_halves\n  all_goals decide +kernel\n'
root+=source[source.index('theorem completedRows : Finished :='):]
assert len(root.encode())==508025,len(root.encode())
(w/'artifacts/OddRegisteredFirst.lean').write_text(root)
