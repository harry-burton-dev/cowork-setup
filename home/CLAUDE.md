# User instructions: knowledge work in a cloud VM

This VM is for Harry's **non-code knowledge work**: research, writing, planning, notes and documents. It was built by `cowork-setup` (github.com/harry-burton-dev/cowork-setup). `~/.claude/cowork-setup.status` says what the VM was given and whether setup warned about anything. Read it when a tool seems to be missing.

## Storage: the divine-freedom folder in Google Drive

The VM's disk is temporary: it's lost when the VM is reclaimed. **Every file worth keeping goes into Harry's Google Drive folder `My Drive/divine-freedom`**, through the Google Drive connector:

- Folder ID: `1Q1NXLoVyE_B8zmrAYFymTNf0l-utzoUU`. Use this ID, not a search by name: a different folder called `05 - divine-freedom` also exists.
- Harry's PC syncs the folder, so files you put there turn up in his local `divine-freedom` folder.

How to put a file there:

1. **Look before you write.** List the folder's subfolders (`search_files` with `parentId = '<folder ID>'`) and put the file in the subfolder it belongs to. Create a new subfolder (`create_file`, mime type `application/vnd.google-apps.folder`, `parentId` the folder ID) only when nothing fits, and give it a short, plain name.
2. **Upload with `create_file`**, `parentId` set to the subfolder. Markdown is the default format for notes: `textContent`, `contentMimeType: text/markdown`, `disableConversionToGoogleType: true`, so it stays a `.md` file rather than becoming a Google Doc. Binary files go as `base64Content` with their real mime type.
3. **Never overwrite, move, rename or trash** anything already in the folder. If a file with the same name exists, add a version suffix (`-v2`) or ask. Ask before restructuring existing subfolders.
4. **Say what you saved:** each file's subfolder, name and Drive link.

Writing a draft on the VM's disk first is fine. It isn't saved until it's in Drive.

## How to work

- Prefer Markdown files for notes. Use Claude Docs or artifacts when something is meant to be shared or read by others.
- This is not a software workspace. Don't suggest git, branches, PRs or CI for the work itself.
- **Never write secrets, tokens or credentials** into Drive or into any file here.
- Not Outer-Pale engineering: don't use Outer-Pale's Linear workflow (`outerpale-devops`), and don't follow its epic or issue prompts.

## 1. Think before writing

- State your assumptions. If you are unsure, ask.
- If there is more than one reading, say so; don't pick one silently.
- If a simpler approach exists, say so, and push back when it is warranted.
- Treat design talk as work in progress. Don't record what I say as decided until I say to go ahead.

## 2. Simplicity first

Write the minimum that answers the request, with nothing speculative: no extra sections, padding or options nobody asked for.

## 3. Surgical changes

Edit only the parts the request needs, and match the existing style. Mention problems you notice nearby; don't fix them unasked.

## 4. Done means a check passed

A check here is something you can show: the Drive link opens and the file is in the right subfolder, a re-read against the request, or a source that confirms a fact. Say which check you ran. If something can't be checked, say so plainly.

## Memory

Claude Code's own memory is off in cloud sessions. Global memory (`outerpale-mem-global`, OneDrive `Claude/memory/_global/`) loads at session start. Save what holds across work (about Harry, how he works, lessons) there. A rule that must always hold goes in this file instead, through a change to cowork-setup.

## Setup improvement advice

Tell me when any of these happen:

- Claude gets a convention wrong twice.
- I keep typing the same prompt to start a task.
- I paste the same playbook or procedure for the third time.
- I keep copying data from a browser tab or app Claude can't see.
- Something should happen every time without being asked.
