# AGENTS.md

## Tool permissions

To run a bash command, follow these instructions:

- Run it normally, it might get automatically approved or rejected by
  the configured permissions.
- If it's not, it will be handled by the smart-approve policy. It
  might allow it, or reject it suggesting to try something safer and
  only retry if there is no alternative, in which case the request
  will pass through to the user.
- In that case, if there is no alternative, before retrying, try the
  sandbox below.
- If the sandbox is not suitable, then either adapt the sandbox
  command as explained below, or retry the original command. Both of
  them will require an explicit user approval.
- To adapt the sandbox command, use the script at
  ~/.local/bin/agent-sandbox as reference. If the command requires a
  package that is not in the sandbox, stop and ask for it. Otherwise,
  just add the required options (--expose and --share to expose a
  directory read-only or share it writable respectively, or other
  `guix shell` options).

### Sandbox

`agent-sandbox DIR COMMAND ARGS...` runs COMMAND inside a confined
Guix container. It is the place for anything the host is not safe for:
there is no network access, the host environment is stripped, and the
host file system is read-only except for what is explicitly
shared. COMMAND runs with DIR as its working directory, under the
user's current Guix profile, and the only host path where its writes
persist is DIR, the project directory, shared writable, which doubles
as the agent's scratch space (e.g. for build caches). Anything else
the container writes (its /tmp, its bare $HOME) is ephemeral and
vanishes when it exits. If unsure whether the sandbox can serve a
command, just try it: it is confined, so a failure costs a moment and
nothing else.

The sandbox is not allowed globally: each project opts in by allowing
`agent-sandbox ~/path/to/project` in its configuration. Always invoke
it with the project root's ~-relative path, unquoted so the shell
expands it, matching the project's allowance; anything else goes
through the normal approval flow.

Sandboxes are in Mistral Vibe roadmap:
https://github.com/mistralai/mistral-vibe/issues/1678. One per
session, if the sandbox was used, check whether they are already
implemented.
