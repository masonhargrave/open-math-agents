# Owner authentication for research submissions

Research pull requests are submitted as **@masonhargrave**. Read access and writes to the owner's fork can proceed through the connected GitHub app. This installation has returned HTTP 403 when opening upstream pull requests.

At the start of a run and again immediately before each submission, run `python3 tools/owner_identity.py` in the automation directory. This invokes both `gh auth status --hostname github.com` and `gh api --hostname github.com user --jq .login`. It accepts only the exact owner. If the active workspace already has an owner-only configuration location or a platform-injected credential, use that environment for the command. Check the author's login, fork, exact head SHA, changed file and URL after opening a PR.

On loss of a working session, notify Mason privately as soon as the failure is detected. Report whether the error indicates a missing local session, rejected credentials or connectivity. Preserve the verified proof and check for a matching existing PR before retrying. Research, receipt checks and fork checkpoints can proceed independently.

## Restoring this runner

Use interactive `gh auth login --hostname github.com --git-protocol https --web`. With no usable system keyring on this Linux runner, set `umask 077`, set `GH_CONFIG_DIR` to a new owner-only directory on a verified memory-backed filesystem, and run the login there. The browser approval belongs to Mason at https://github.com/login/device. Send the short-lived user code only to Mason in the private conversation. The CLI detects approval itself. Run the identity check immediately after approval.

This runner’s previous configuration pointer survived but its target directory disappeared. Both identity commands then reported no session. Its replacement reported an active owner account and stored its local fallback file in private tmpfs with mode 0600. The session DBus/Secret Service was unavailable, and the fresh environment supplied neither GH_TOKEN nor GITHUB_TOKEN. These observations establish loss of local session state. The prior token's server-side revocation and the cause of the directory removal were not established.

The default GitHub CLI configuration directory on this runner is a symlink into that private tmpfs directory. A new shell or an empty checkout on the same runner can use standard gh commands. The link contains no credential. If a later runner has a dangling link, point it at a freshly authorized private configuration after inspecting ownership. Preserve any existing active configuration.

The credential is expected to disappear with this runtime. A fresh scheduled runner needs either a platform-managed secret explicitly injected for the owner, a supported persistent encrypted credential store, or renewed device authorization. No such managed facility has been demonstrated for these scheduled runs. The connected GitHub installation is a separate credential with separately scoped repository access. Keep authentication files, logs containing secrets, OAuth codes and tokens outside Git, artifacts and run journals.
