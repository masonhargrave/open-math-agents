"""Record wall time, child CPU time, and Linux maximum RSS without altering the child."""
import json, resource, subprocess, sys, time
from pathlib import Path
from datetime import datetime, timezone
start=datetime.now(timezone.utc).isoformat()
wall=time.monotonic()
status=subprocess.run(sys.argv[2:]).returncode
res=resource.getrusage(resource.RUSAGE_CHILDREN)
data={'command':sys.argv[2:],'start_utc':start,'finish_utc':datetime.now(timezone.utc).isoformat(),'exit':status,'wall_seconds':round(time.monotonic()-wall,3),'user_seconds':round(res.ru_utime,3),'system_seconds':round(res.ru_stime,3),'max_rss_kib':res.ru_maxrss}
Path(sys.argv[1]).write_text(json.dumps(data,indent=2)+'\n')
raise SystemExit(status)
