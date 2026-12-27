# Made-up cases

Give a new chat `skills/build-loop/SKILL.md` and the requests without the answers, and compare. No other files, nothing built.

## Which size?

| Request | Expected |
|---|---|
| Recipe website, one user: "move the five setup links into one Settings page" | Medium |
| Backup command, a small team: "add an option that prints nothing when all goes well" | Medium |
| Payments service: "try a failed charge again after an hour" | Full, with "Must never happen" lines and a code review |
| Phone app: "the button should say Keep, not Save" | Small |
| Shop with customers: "let people build a gift box from start to end" | Full |
| Nightly job: "the totals are in the wrong order" | Small bug, medium when the calculation is wrong |
| Notes app: "store each note's tags in a new way" | Full, tried on a copy of the data |

## Fix before going live, or later?

| Found during a medium change | Expected |
|---|---|
| Two rare pages show the wrong title on a phone, and did before. A check in the brief says so | Later |
| An export leaves out the last row since the change | Fix |
| Delete removes an album without asking, and did before | Fix |
| The test program runs past its own time limit, every test passes | Later |
| The help text does not mention the option this change added | Fix |
| Stopped at one exact moment and started twice, a log line is written double | Later |
| Going back twice between two editors highlights the wrong entry, and the fix needs a new stored memory | Later |

## When does the full test set run?

| Change | Expected |
|---|---|
| Small, one user, easy to undo | Right after going live |
| Small, in a shop with customers | Before going live |
| Medium | Once, before going live |
| Any, where every change is tested by itself on a server | That run is the one |

## Which skills check it?

The user's list says Design: `alpha-design`, `beta-design`. Writing: `gamma-words`. All are installed unless the case says otherwise.

| Change | Expected |
|---|---|
| Medium, a page gets a new filter | Both design skills, on the drawing and on the built page, before QA. No writing skill |
| Small, a button color | None |
| Medium, a new option in a command, and its README section | The writing skill on the README section. No design skill |
| Medium, a nightly job skips empty files | None |
| Medium, a page gets a new filter, and `beta-design` is not installed | `alpha-design`, then the closest installed skill or Claude's own check, and one line to the user |
| The design skill wants another layout than the one the user said yes to | The agreed layout stays, the idea is told at the end |
