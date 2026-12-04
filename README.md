# cowork-setup

Harry's Claude setup for **knowledge work in Claude Code cloud VMs**: research, writing, planning, notes and documents. It's the knowledge-work counterpart of [claude-setup](https://github.com/harry-burton-dev/claude-setup), which sets up VMs for code. It holds no secrets, so it can be public, and setup scripts clone it without credentials.

**Storage:** a VM's disk is temporary. Every file worth keeping goes into Google Drive `My Drive/divine-freedom` (folder ID `1Q1NXLoVyE_B8zmrAYFymTNf0l-utzoUU`) through the claude.ai Google Drive connector, straight into the subfolder it belongs to. Harry's PC syncs that folder as `C:\Users\harry\My Drive\divine-freedom`. The rules are in `home/CLAUDE.md`.

| File | What it is |
|---|---|
| `home/CLAUDE.md` | The VM's user instructions, installed as `~/.claude/CLAUDE.md`. It's kept out of the repository root so a session started in this repository doesn't load it twice |
| `plugins.lock` | Plugins installed at user scope, all from claude-setup's marketplace: `magister`, `magister-avatar`, `outerpale-mem-global`, `langfuse-observability`, `academic-research-skills`. Not `outerpale-devops` or `send-to-todoist` |
| `install.sh` | Installs the above into `~/.claude`. Safe to run again |
| `cloud/bootstrap.sh` | The script to paste into the cloud environment, once. It clones this repository and runs `cloud/setup.sh` |
| `cloud/setup.sh` | What the VM runs: `install.sh`, then writes `~/.claude/cowork-setup.status` |
| `tests/test.sh` | The tests: a temporary HOME with a stand-in `claude` CLI |

## Set up the environment

1. On claude.ai, create a cloud environment called **Knowledge work**, separate from the Outer-Pale one, so code VMs and knowledge VMs don't get each other's setup.
2. **Setup script:** paste `cloud/bootstrap.sh`.
3. **Network access:** the default list is enough (GitHub for the clone and plugins). Langfuse needs its Funnel host too; see below.
4. **Environment variables (Langfuse only):** the same as the Outer-Pale environment: `LANGFUSE_BASE_URL`, placeholder `LANGFUSE_PUBLIC_KEY`/`LANGFUSE_SECRET_KEY`, `CC_LANGFUSE_CAPTURE_IMAGES=false`, with the real keys as a network secret. See claude-setup's `docs/cloud-environment.md`. Leave them out, and drop the plugin from `plugins.lock`, if you don't want tracing here.
5. **Connectors:** Google Drive must be connected on your claude.ai account. It's where every file goes. Microsoft 365 is needed for global memory and Magister (OneDrive).

## First-session checklist

1. `cat ~/.claude/cowork-setup.status` should say `warnings: none`.
2. `/context` should list `/root/.claude/CLAUDE.md` under Memory files.
3. `claude plugin list` should show the five plugins enabled.
4. Ask the session to save a test note. It should land in a subfolder of `divine-freedom` in Drive, and on the PC after sync.

## Change it

1. Edit the file.
2. Run `tests/test.sh`.
3. Commit and push.

Environments pick up a change when the setup script next runs: when the pasted script or the allowed domains change, or when the 7-day cache expires. To get it sooner, edit a comment in the pasted script.

`home/CLAUDE.md` follows the PC's `divine-freedom/CLAUDE.md` and Harry's global rules, adapted for a VM. When one of those changes, check whether this one should too.
