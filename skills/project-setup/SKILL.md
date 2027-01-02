---
name: project-setup
disable-model-invocation: true
description: Bring the build loop into a project: one contact, a shared record every new chat reads, and one place for what is true for this project only. Switches the loop on for that project. Starts only when the user asks for it.
---

# Set up the build loop in a project

The loop stays the same everywhere and lives in its package. The project gets only its own facts and its own record.

To switch it off, or on again after that, do only step 7. Otherwise, when invoked:
1. Read the project's instruction file (`AGENTS.md`, `CLAUDE.md` or `GEMINI.md`), its README and any planning or handoff files. Look at what is unfinished.
2. Write `WORK.md` in the project root from the first template below, filled with what you found. Bring open items over from an old handoff file, and replace that file's text with one line that points to `WORK.md`. Delete nothing.
3. Add the second template near the top of `AGENTS.md`, with the user's name. Create `AGENTS.md` if it is missing. When the project already has a `CLAUDE.md`, or a `CLAUDE.md` exists in a folder above it, add `@AGENTS.md` to the project's `CLAUDE.md` so Claude Code loads it too. Do the same in `GEMINI.md` when the project has one. Keep a copy of any file you change outside the project's own files if the project has no version control.
4. Fill in "This project" from what you find, and try the first three lines before writing them down. Look before and after: when stopping the copy or running the tests leaves something running or on disk, in the computer's folder for temporary files too, make the fix the first item under Next in `WORK.md`, to be done before any other build. Point to a file that already says it. Leave a line out when there is no answer yet.
5. When the project holds software and has no version control, start git in it, on this computer only. First list what stays out (passwords and keys, personal or customer data, large generated files), then read the list of files before the first save.
6. For software that already exists, write `PRODUCT.md` and `FEATURES.md` from the code, in the shape the `build-loop` skill's record.md gives. Hand a large one to a separate worker agent and check a few claims yourself. Leave `design/screens.json` and its script to the first build.
7. Switch it on: write `{"on": true}` to `.agents/build-loop.json` (or update `.claude/build-loop.json` if the project already uses that one). To switch it off, set `on` to false in every copy that exists, or remove the file.
8. When there is a `PROJECTS.md` in the folder of this package, add the project to it. Tell the user what they can do now, in two sentences, and ask about the first unfinished item only if it needs them.

When other people share the project's files, keep the loop's part private to this computer: put the text for `AGENTS.md` in your agent's local override file (`CLAUDE.local.md` in Claude Code, `AGENTS.override.md` in Codex, or a gitignored `AGENTS.md` when the repo has none), and list that file, `WORK.md`, `.agents/build-loop.json` and any record file the team did not ask for in `.git/info/exclude`.

Change nothing else in the project.

## WORK.md

```
# Work in progress

## Waiting on <name>
Nothing right now.

## In progress
Nothing right now.

## Next

## Decided, with no other home
```

## Text for AGENTS.md

The first part is the same in every project. The second holds only what is true here.

```
## One contact

<name> talks to you as their single point of contact, in their own words. You choose the command, skill, agent and model, run them, and come back with the result or the one decision only they can make. Never ask them to run a command or start a new chat to get something done.

- `WORK.md` is the shared memory between chats: read it at the start of every chat. When <name> opens with something unrelated, do that first. When asked where things stand, answer from it and check anything that could have changed.
- Update it in the same turn that something starts, stops, finishes or gets decided, so a chat can be closed at any point. Read it again right before editing, since another chat may have changed it, and touch only your own lines.
- **In progress:** each item says what was asked for and when, which screens, features and saved data it touches, where the brief and files are, which checks pass, the round, and the next step. A chat that has seen nothing else can carry on from it.
- **Waiting on <name>:** each item has the question and your recommended answer.
- Remove what is finished. A decision goes to the file that owns the topic, and stays here only when none does. Keep the file under about 100 lines.

## This project

- **Used through:** <screens, commands, or nothing directly>, by <who>
- **Start a practice copy:** <command, what stands in for the outside world, and how to stop it and remove its data>
- **Tests:** <the full set and how long it takes, and how to run one test alone>
- **Goes live:** <how a version is saved, how it is switched on, how to go back>
- **Must never happen:** <the harms that count for every change here>
- **Skills:** <step: skill, and what it is for. Only when this project needs one that is not on the user's own list>
- **Tools:** <kind of work: the connected tool, the exact place in it, and "read only" or "may write". Only when the user named one, or answered which of several to use>
- **Record:** <the folder with PRODUCT.md, FEATURES.md, HISTORY.md and design/>
```
