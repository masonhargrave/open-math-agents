"""Require the research owner's live identity; stdout and diagnostics contain no tokens."""
import subprocess
import sys

OWNER = "masonhargrave"


def check():
    status = subprocess.run(
        ["gh", "auth", "status", "--hostname", "github.com"],
        capture_output=True, timeout=35,
    )
    identity = subprocess.run(
        ["gh", "api", "--hostname", "github.com", "user", "--jq", ".login"],
        capture_output=True, text=True, timeout=35,
    )
    if status.returncode or identity.returncode:
        diagnostic = (status.stderr + status.stdout).decode(errors="replace") + identity.stderr
        detail = "identity check failed"
        if "401" in diagnostic or "Bad credentials" in diagnostic:
            detail = "GitHub rejected the credentials"
        elif "not logged into" in diagnostic or "please run:  gh auth login" in diagnostic:
            detail = "no CLI session available on this runner"
        elif any(term in diagnostic.lower() for term in ("could not resolve", "timed out", "error connecting")):
            detail = "GitHub is unreachable"
        raise RuntimeError(
            f"Owner CLI unavailable ({detail}); notify Mason privately. "
            f"gh auth status exit={status.returncode}; gh api user exit={identity.returncode}."
        )
    if identity.stdout.strip() != OWNER:
        raise RuntimeError("Active GitHub account differs from masonhargrave; notify Mason privately.")
    return OWNER


if __name__ == "__main__":
    try:
        print(check())
    except (OSError, RuntimeError, subprocess.TimeoutExpired) as error:
        sys.exit(str(error))
