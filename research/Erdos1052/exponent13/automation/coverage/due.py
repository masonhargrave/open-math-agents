"""List the mathematical obligations due on one hourly pass, in the runner's UTC clock."""
import argparse
import json
from datetime import datetime, timezone
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--at', help='ISO 8601 instant with timezone; defaults to now')
    parser.add_argument('--data', type=Path, default=Path(__file__).with_name('allocation.json'))
    args = parser.parse_args()
    d = json.loads(args.data.read_text())
    at = datetime.fromisoformat(args.at) if args.at else datetime.now(timezone.utc)
    if at.tzinfo is None:
        parser.error('--at must include a timezone')
    hours = (at - datetime.fromisoformat(d['epoch_utc'])).total_seconds() // 3600
    if hours < 0:
        parser.error('time is earlier than the allocation epoch')
    for lane, items in d['cycle'].items():
        row = items[int(hours) % len(items)]
        print(f"{lane} — {d['roles'][lane]}\n  {row['key']}: {row['work']}")
    print("Recover the latest passing checkpoints and recorded missed slots. Advance the oldest unserved case after a finished, duplicated, or externally owned obligation.")
if __name__ == '__main__':
    main()
