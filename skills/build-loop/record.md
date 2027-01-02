# The record

It belongs to the project, and exists for you and the agents: what to read before a change, what to test, and what happened before. The three `design/screens` lines and everything about pictures and the map are only for a product with screens. Without them, a feature's examples stand in its `FEATURES.md` entry, and a test runs them.

| File | Holds | Written |
|---|---|---|
| `PRODUCT.md` | The purpose, the people, the principles and the limits | When one of those changes |
| `FEATURES.md` | How each feature works today | By the builder, in the same change as the code |
| `design/briefs/` | The agreed scope of what is being built now, with its flow, and the note of each prototype | Before Build. At Go live it moves to `design/history/<version>/`, and what waits for an answer stays here as a brief of its own. A prototype's note stays until the user keeps it or drops it |
| `WORK.md`, project root | What waits on the user, what is in progress, what is next | Whenever that changes. The rules are in the project's instructions (`AGENTS.md` or `CLAUDE.md`) |
| `design/screens.json` | Each screen a change has touched so far: name, flow, how to reach it with practice data, what it must say, and which button leads to which screen | In the same change as the product |
| `design/screens/` | A picture of each one, taken from the running product | By the script, at Go live |
| `HISTORY.md`, next to the product | One entry per version, newest first | At Go live, before the version is saved |
| `design/history/<version>/` | The earlier pictures of the screens that version changed | By the script |

- **One fact, one file.** `FEATURES.md` says how it is now, `HISTORY.md` how it got there, and `WORK.md` what comes next. A plan never doubles as a description: once built, what is still true goes into `FEATURES.md`.
- **A prototype** gets its note and nothing else here. `FEATURES.md`, the screen list and `HISTORY.md` start when the user keeps it. When they drop it, one line in `HISTORY.md` says what they learned.
- **Planned work** in `WORK.md` says what the user will be able to do and why, in the order it will be built. Mark an idea they have not said yes to as an idea.
- **Keep the documents true.** Add a check or test in the project that fails when a screen is in no feature's entry, or an entry names a file, function or screen that is gone. QA gets the entries as well as the checks, and reports where the product behaves differently.
- **Read only the entries you need.** Do not load the whole file into every chat.
- **The script is also a test.** It opens every screen on the list in a running copy and fails when one cannot be reached, does not say what it must, or lacks a button the list names. The builder creates the list and the script with the first build that changes a screen. Only the screens a build touches go on the list, so it fills up as the product changes.
- **Drawings are for what is not built yet.** Once built, pictures replace them.
- **The map of the product is generated** from the same list, pictures and history: one sheet per flow plus the versions with before and after. It is an artifact of its own, apart from the canvas of a request. Never draw it by hand. Bring it up to date when a version is finished, and send only the sheets that changed.
- **One number per version:** the entry in `HISTORY.md` and the version saved at Go live carry the same one.
- **Versions:** x.0 for a redesign or a new area, 1.x for a new feature or a changed screen. A fix that changes no screen gets a line in the current entry, with its size.

```
## <feature, as the user would say it>
- **What they can do:** <one or two sentences>
- **How it works:** <what starts it, who does what, where the result is kept, the limits, what happens when it fails>
- **Code:** <files and main functions, in backticks>
- **Screens:** <ids>, or without screens **Example:** <what goes in and what comes back>
- **Checked by:** <test files, or "nothing">
```

End `FEATURES.md` with the rules that hold everywhere, and one line per code file on what it owns.

```
## <version>, <date>: <what the user can do now>
Asked for: "<their words>"
Changed: <what, and why this way>
Size: <small, medium or full, and whether it moved up on the way>
Turned down: <options rejected, and why>
Screens: <ids>
Learned: <what QA or the user caught that the checks missed, and the test that now catches it>
```

The scripts belong to the project, because they know how to start it and reach each screen. Before writing one, look at how an earlier project did it, when there is a `PROJECTS.md` in the folder of this package that lists them.
