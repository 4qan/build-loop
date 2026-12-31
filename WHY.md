# Why the loop is built this way

Background for changing the loop. Nothing reads this at run time. Researched 2026-12-27 by two research agents; pages were mostly read through a summarizing tool, so open a source before quoting a figure. "Job Desk" is the first product built with it, part of [claude-job-pipeline](https://github.com/4qan/claude-job-pipeline).

| Choice | Resting on | Strength |
|---|---|---|
| One builder, one separate QA that never sees the code | [Cognition](https://cognition.com/blog/multi-agents-working), [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps): agents praise their own work | First-hand |
| The builder writes its tests first. For a full change, someone else then looks for what they miss, with the brief and the version from before | Tests written after faulty code found 14% of the faults, and tests written without that code 25% ([2607.05139](https://arxiv.org/abs/2607.05139)). A checker in a fresh context found more planted faults than the builder's own tests, but its wrong tests often blocked correct programs ([2610.28667](https://arxiv.org/abs/2610.28667)), so a test can be disputed. Both are preprints. Why it is done after the build and not before: see [the comparison](#who-finds-what-the-builders-tests-miss) | Studies, and tried on three made-up products |
| Few agents, one at a time on the same files | [Multi-agent setups did 39 to 70% worse on step-by-step planning](https://arxiv.org/abs/2512.08296) | Measured, not on coding |
| One `WORK.md`, no board or ticket system | No study compares them. [Beads was too much for short lists](https://llbbl.com/posts/2026-06-21-six-months-git-native-issue/) | First-hand, one user |
| Read `WORK.md` again right before editing it | [Parallel chats overwrote each other's notes](https://dev.to/kenimo49/i-ran-3-claude-code-sessions-in-parallel-for-8-hours-they-overwrote-each-others-context-twice-4bba) | First-hand, one user |
| `FEATURES.md` is read one entry at a time and never loaded into every chat | Same source as the next line | Measured |
| Lessons become tests, and notes stay short | [Context files gave no clear gain and cost about 20% more](https://arxiv.org/html/2602.11988v3), [OpenAI moves rules into code](https://openai.com/index/harness-engineering/) | Measured and first-hand |
| Ask before building, a few questions with a recommendation | [Asking first nearly matched a full spec](https://arxiv.org/html/2603.26233v3) | Measured, simulated user |
| The flow is settled before the screens, with its branches and what can go wrong | Asked for by the author twice, 2026-12-27 and 2026-12-28. The full list of what can go wrong stood in the brief, after the yes on the screens. In one project, review and QA found two such cases only after the build | First-hand, and shared pattern |
| No round of rough screens between the flow and the finished ones | The flow settles the structure, and each round costs the user one more yes | Judgment |
| A flow only when a step or decision changes, and it is not kept up to date after the build | A moved link has no branches. `FEATURES.md` already says how it works, and two descriptions drift apart | Judgment |
| One section on how to talk to the user, for everyone who uses the loop | The author, 2026-12-28: the person deciding may not be technical. The rules about questions stood in several steps, and none said to explain what a choice means | First-hand, and shared pattern |
| A message that asks something has a fixed shape, and ends with the question | Practice runs on 2026-12-28, 3 to 5 for each request: asking for "only what they need" left lists of later questions in front of the question. The shape took them out | Tried, few runs |
| No answer is not a yes | Claude Code can be [set to close an unanswered question](https://code.claude.com/docs/en/tools-reference#askuserquestion-tool-behavior) and go on | Documented |
| Sonnet at medium for builder and QA | [Anthropic's starting point for Sonnet 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6) | Maker's advice |
| Harm is asked about while sorting, and tested by trying to cause it | Job Desk, 2026-12-27: a run that only prepares could have sent an application. The loop had passed it, and writing the documents found it | First-hand, once |
| Going live has a fixed order, and each project writes down its own way | Job Desk, 2026-12-27: 17 dated copies made by hand, and no step in the loop | First-hand, once |
| Looking back only for a bet, with no numbers by default | The author, 2026-12-27: useful, but it depends on the project and is not for each simple request | Judgment |
| A log of surprises, and nothing that acts on it | An idea from 2026-12-27. See "What is known about loops that learn": first find out whether anything repeats. 10 builds and 3 repeats are judgment | Trial |
| Three sizes: small, medium, full | Job Desk, 2026-12-27: a menu change got the full treatment and took 78 minutes. The numbers (5 checks, one QA pass) are judgment | First-hand, once |
| A look at the product before the size, and three questions: what a mistake costs, whether it stops people, what else behaves differently | The words of a request do not show what it touches. Compound also reads a little before it sizes, and dropped a limit on changed lines because [it stood in for the question of consequence](https://github.com/EveryInc/compound-engineering-plugin/blob/main/docs/solutions/skill-design/review-cost-is-in-entering-the-spine-not-the-findings.md) | Shared pattern, and tried: see "How the size was tested" |
| Medium when unsure, and never full on doubt alone | The author, 2026-12-28: rather safe than risky, but not at the cost of a long wait for a small fix | First-hand |
| A light path for prototypes: the flow and screens as always, then one walk through the main flow | The author, 2026-12-28: after the screens were agreed, a prototype took 30 to 40 minutes, much of it tests. Every new prototype counted as "a new flow from start to end", which is full, and no question asked whether it would be kept | First-hand, once, and shared pattern |
| A prototype reads real data, and changes nothing real | The author, 2026-12-28, turned down "made-up data only": real data is what makes it convincing. Matt Pocock's rule for screens is the same | First-hand, and shared pattern |
| The note of a prototype is in the project, also when the loop is not switched on there | The brief of such a project is in a temporary folder that the next chat cannot see. In 2 of 2 practice runs a new chat found the note, kept what was agreed and asked only about what was open | Tried, few runs |
| When unsure what the user means, ask first, at any step | The author, 2026-12-28: rather one question than the wrong path. Before, the rule only said what to ask about | First-hand |
| A small change is never a prototype | Practice runs on 2026-12-28: "let me try out a darker header" was treated as a prototype in 2 of 2 runs, which is more work than making it and undoing it | Tried, few runs |
| The chat that does the work also picks the size | Practice runs on 2026-12-28: calling a risky request a quick and tiny thing did not make the size smaller in 15 of 15 runs. Not tried at the end of a long chat | Tried, few runs |
| A fault is sorted by who caused it and whether it matters | Same build: 31 minutes on four small faults, one of them from the change. The fix for an old one added the most complicated code | First-hand, once |
| A serious fault that stays in is named to the user before going live | The chat that sorts the faults also wants to be done. In practice runs on 2026-12-28, with one user and no yes needed, it told the user beforehand in 0 of 6 runs without the rule and in 6 of 6 with it, and stayed silent about a cosmetic fault | Tried, few runs |
| The size stands in the history and in the log, small changes included | What the author notices is mostly slowness, so the rules lean toward speed. The log left small changes out, so one that was sized too small could never show up | Found by reading |
| Small faults are fixed without asking, in one round after going live | Two builds pulled in opposite directions. 2026-12-27: 31 minutes on small faults before going live. 2026-12-28: five were brought to the user as a question, who asked why they were not simply fixed. Live first, because nobody can always tell beforehand that a fix is small, and then a wrong guess holds nothing back | First-hand, twice. Not yet tried on a real change |
| That round stops on things that can be seen: a fix fails, breaks something, or is not small after all. At most 5 faults, and no second round after a "go on" | The user's worry: each fix turns up the next one. "Am I off track?" is a judgment, and these are easier to see. The limit of 5 is GSD's | Shared pattern, see below |
| Related tests while building, the full set once | Same build: 51 of 78 minutes were spent waiting on tests. 15 full runs of one test found no fault in the product that a single run would have missed | First-hand, once |
| The user can attach any skill to any step, and the loop names none of them | The loop first carried the names of two design skills, and 1.7 still allowed only two jobs, design and writing, so a coding skill had no place. Spec Kit, GSD and BMAD all let the user attach anything | Shared pattern |
| The list lives outside the loop and is shared by all projects. A project can add its own line | [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/docs/customize/customize-bmad.md): changes sit next to the defaults, so an update never overwrites them, with a team layer and a personal one | Shared pattern |
| The user asks in plain words, and Claude edits the list | BMAD does the same through one skill. The reminder hook points to the rule, because the loop is not loaded in a chat that only talks about it | Shared pattern |
| QA gets no skills, and a skill with its own whole process is not attached | QA judges as a person. Two processes at once would both decide what comes next | Judgment |
| Claude picks a connected tool by itself, and a tool the user names comes first | Practice runs on 2026-12-28 with stand-in services: with no tool named, it picked the fitting one each time, and noticed when two fitted. So the user assigns only what matters to them | Tried, few runs |
| Asking before every change in an outside service, and "fix it" is not the yes | Same runs: under a first wording, 1 of 2 runs with a clear fix changed the stand-in database without asking. After the rule named "fix it", 8 of 8 asked, and an exactly named change went through without a second question | Tried, few runs |
| `WORK.md` and the record stay in the project, and other places get a copy | Same runs: "all documentation lives in Notion" had moved the work list there, where a new chat does not read it. BMAD also keeps the project's files as the original | Tried, and shared pattern |
| A `general-purpose` agent tests when the project names another browser tool | The `qa` agent has a fixed list of tools, which keeps the code out of its reach, and the package cannot know every browser tool. Opening its list to all connected tools would also hand it the live services | Judgment |
| The built screen gets a design check, before QA so that QA sees the fixes | 2026-12-27: only the drawings were checked. The builder was not told to look, and QA is told to leave out taste | Found by reading, not yet by a build |
| A builder holds back a case that could do harm or cost much rework, finishes the rest and asks. Smaller choices it makes and lists | The author, 2026-12-29: you learn more once you build. Practice runs the same day on a made-up shop, where the brief did not say what happens to an order that is partly shipped: under the old rule 3 of 3 builders named the gap, and 2 of them had already built a full refund for goods that were sent. With harm named first, 4 of 4 held it back, and 3 of 3 with a second gap. An earlier wording asked first whether the choice was easy to change, and 1 of 3 paid out, because it was one line of code | Tried, few runs |
| What nobody planned for is settled before the faults are sorted, and what a tester expects is an opinion | The table only knew faults, so a case with two sensible answers had no row. In 3 of 3 practice chats the main chat used what the product already does, asked only what was the user's, and dropped a tester's wish. That was from reading situations, not from a build | Tried, few runs |
| The part that is right either way goes live, and only the open part waits | The author, 2026-12-29: ship what can be shipped with confidence, then say what was planned, what is live and what waits. Under the old rule the practice chat held back the whole change for a gift card question | First-hand, and tried once against the old rule |
| The same builder goes on after the answer | It [keeps everything it saw and did](https://code.claude.com/docs/en/sub-agents#resume-subagents) within the same chat. Tried once: it read the changed brief and went on. GSD starts a new one because resuming broke for them. We do that only in a new chat | Documented, tried once |
| Three rounds at most | Judgment | None |
| A change that could do harm asks before it goes live | The author, 2026-12-29. In practice runs the same day on a tool with one user, "archive newsletters by itself at night" went live without a question at that point in 2 of 3 runs, and in 0 of 3 with the new wording | First-hand, and tried, few runs |
| The loop does not change its own rules from inside a project | An audit on 2026-12-29: a practice chat planned to edit the rules right after one correction, without a test, and here that counts in every project at once. It also went against the log, which changes no rule. In an installed copy the edit is lost with the next version | Tried once |
| A bug that is not small gets a brief, once the cause is known | The test writer, the review and the harm tests all start from the brief, so the most dangerous bugs were checked the least. Compound also writes the cause, the fix and the tests down before it changes code, and lets only a one-line bug skip the digging. Superpowers goes on from the failing test alone | Shared pattern |
| The history is written before the version is saved | In 6 of 6 practice plans on 2026-12-29 it was written after, and nothing saved it. GSD saves its notes separately, after the code. Ours go in together, so going back takes both back | Tried, few runs |
| Of two requests on the same files, the one that needs no answer goes first | In 1 of 3 practice plans on 2026-12-29 a one-word change waited for the answers about a new feature, with the old rule as the reason | Tried, few runs |
| Several requests get one proposal for the user to approve: what goes together, what comes first, what runs at the same time | The author, 2026-12-31. On a real change that day three requests became one medium change without a word about it, and a fourth was added while the builder worked. In 3 of 3 practice chats the old rule decided the order by itself and went straight to a design question. With the new one, 9 of 9 brought a proposal first, and two small requests got no question about the order. When one of the requests got stuck, 1 of 3 still asked two questions in one message. Superpowers names the parts and agrees on an order, Compound shows the breakdown and asks where to start, and `/batch` shows its plan first | First-hand, tried, and shared pattern |
| Requests may go together, and may be built at the same time | The harnesses disagree. Superpowers never runs two builders at once, Compound and GSD do for parts that share nothing. We let Claude weigh it and the user decide. Superpowers and Compound also design one at a time, but three changes to one page are easier to judge in one look | Judgment |
| A request that comes in during a build never slips into that build | It would skip its own size. The one on 2026-12-31 lets the product read mail by itself, and went into a medium change as a sixth check. In 3 of 3 practice chats it now waits its turn while its questions are asked | First-hand, and tried, few runs |
| The brief names the browser tool for QA, and a missing one is asked about before the build | Without a rule, 1 of 3 practice chats on 2026-12-29 noticed that none was connected. As a line among the tool rules it was skipped in 2 of 2. With a line of its own in the brief, 2 of 3 asked | Tried, few runs. Not certain yet |
| Only the prototype part has a file of its own. The steps of a medium and a full change stay in the main file | About half of the main file is not used by a small change, so an audit on 2026-12-29 proposed to move all of that out. A pointer can be skipped, as the reminder showed, and then a bigger change would miss its steps. The prototype path is chosen once, at the start, so its pointer has a clear moment. Claude Code [advises separate files for detail](https://code.claude.com/docs/en/skills#add-supporting-files) | Judgment, and tried, few runs |
| The pictures show the order and no exact conditions | The audit found three places where a picture or the README said something else than the rules | Found by reading |
| The builder and the test writer write the tests against harm, and Claude proves them | Three workers were told to write the same tests. In an earlier build several of them passed with the protection taken out, so that proof is the part worth keeping | First-hand, once |
| The list of screens grows with the changes | The first build after setup had to list every page of the product, which nobody had been told about. The price: a new page that nobody lists goes unnoticed | Judgment |

## How it compares with known harnesses

Read in their own files on 2026-12-27.

| Part | [Superpowers](https://github.com/obra/superpowers) | GSD 1.42.3 | [Spec Kit](https://github.com/github/spec-kit) | [EGM](https://github.com/google/elephant-goldfish-model) | This loop |
|---|---|---|---|---|---|
| Installed | Once, for all projects | Once, for all projects | A tool once, then `specify init` in each project | Once, for all projects | Once, for all projects (since 1.2) |
| Starts | By itself: a hook loads its main rule in every new chat | By command | By command | By command. Its skills carry a setting that keeps Claude from starting them | By command with the same setting, or by itself in a project that is switched on. A loop that starts everywhere was turned down |
| Kept in the project | Its plans | `.planning/` | `.specify/` and the specs | The documents it reviews | `WORK.md`, `FEATURES.md`, `HISTORY.md`, `design/` |
| Fresh eyes | Separate reviewers | Separate agents for each step | Not checked | Separate reviewers | Separate QA |
| Can block Claude | No, strong wording | A guard that only warns, off by default | Not checked | Not checked | No |

### How the size was tested

On 2026-12-28, with 23 requests for two made-up products with real code. For each product, four fresh chats that never saw the rule said how much checking each change deserved. Then both versions of the rule sized every request twice, each time in a new chat.

| | 1.11 | 1.12 |
|---|---|---|
| The size most judges gave | 27 of 46 | 34 of 46 |
| Small, where the judges wanted a tester | 6 | 2 |
| Heavier than the judges wanted | 12 | 7 |

The judges are the same kind of model as the one that is judged, and no person checked their answers. Two lines had been added because they fitted the answers the author of the rule expected. The judges disagreed with those answers, and the lines were taken out. So write the expected sizes before the rule, and have them written by someone who has not seen it. The second look after building was tried on two changes, three times each, one wording before the last. It caught the one that reached too far every time, and so did 1.11, so its gain is not shown. It stays because a rule without a moment was skipped before (saying the size, 2026-12-27).

### Turned down: looking up a change in the feature notes before sizing

On 2026-12-29. The idea came from tools that give an agent a map of the code, such as [Graphify](https://github.com/Graphify-Labs/graphify): before picking a size, search the Code lines in `FEATURES.md` for what would change, and read every other feature that names it.

It was tried on the public copy of the Job Desk with 8 requests, 24 runs for each wording, each in a new chat. For each request, two other chats that never saw the rule first worked out from the code what it would touch. The table counts only the effects both were sure of.

| Sizing step only, per request | 1.17 | With the lookup |
|---|---|---|
| Size picked | The same | The same, in every run |
| Known side effects found, all runs | 42 of 55 | 44 of 55 |
| Time | 31 seconds | 33 seconds |
| Cost at API prices | $0.31 | $0.33 |

The differences in time and cost are within chance. One request, filling in four forms at once, looked better with the lookup: it found the main side effect in 6 of 8 runs and not in 3 of 8. On the other seven it found 38 and not 39. Without the rule, Claude opened the notes in 16 of 24 runs anyway. That project's own CLAUDE.md also tells it to, so a project without such a line could differ.

The limits: one small product, only the sizing and no build, and the effects were scored by the chat that ran the test, which knew the wording. A map tool was not tried. It would be a second description of the code next to `FEATURES.md`. Look at this again when the log shows a change that was sized too small because nobody saw what else used the code, or when the loop runs on a large product without feature notes. A project can already name a map tool in its "Tools" line.

### Who finds what the builder's tests miss

On 2026-12-28, with one feature for each of three made-up products, each built twice. New chats that saw no tests planted 10 faults in each build, 60 in total. All 60 were proven with a small script.

| Tests | Faults caught, of 60 |
|---|---|
| The builder's own | 45 |
| And those of a second builder | 48 |
| And those of someone who wrote them from the brief, before the build, without seeing the code | 51 |

The builder's tests missed 15 faults. Each of those was then put into the product before the last worker looked at it, twice:

| Looking for the 15 | Caught |
|---|---|
| Tests from the brief, before the build | 6 of 15 |
| Someone who looks for gaps after the build | 29 of 30 tries, and in the last one it named the fault but its test was wrong as well |

So the gap-finder was chosen, although reading the code first could make it believe what it sees. It reads the brief first for that reason. An earlier wording without the version from before caught 14 of 20 on the first two products and missed old features that had changed. The comparison was added because of that, and the third product was made afterward to check it. The products are small, the briefs were precise, and the faults come from the same kind of model as the tests. Real changes will show lower numbers.

### Rule by rule

Read in their own files on 2026-12-27: Superpowers, Compound Engineering, Anthropic's `feature-dev` plugin and its article on [harness design](https://www.anthropic.com/engineering/harness-design-long-running-apps), and the installed GSD.

| Rule | What they do | Ours |
|---|---|---|
| Size the work | Superpowers: a change shown whole, a small change, a project. GSD: fast, quick, full. Compound: a trivial route | Same, three sizes. When unsure, Compound takes the fuller route. We take medium, and look first (since 1.12) |
| Say the size first | Superpowers says it in plain words and the user can override | Same, since 1.5 |
| Related tests while building, the full set once at the end | Superpowers: the focused test while iterating, the full suite once before the commit | Same |
| Full set for a small change | Superpowers: always before finishing. GSD fast: existing tests, or a quick check | Between them: live first, full set right after, only when one person has it and it can be undone at once |
| Which faults hold a change back | Superpowers: critical and important ones, minor ones are noted. Problems in code the fix did not touch do not block. Anthropic's reviewer leaves out what was there before | Same, plus: anything that loses data or stops someone, whoever caused it |
| Small faults that hold nothing back (read 2026-12-28) | [Superpowers](https://github.com/obra/superpowers/blob/main/skills/subagent-driven-development/references/final-review.md): noted while building, then one batch before the merge and no second one. What is seen outside the fix never extends it. It decides by itself and lists the rest. [GSD](https://github.com/open-gsd/gsd-core/blob/next/gsd-core/workflows/audit-fix.md): its review never blocks, and fixing is a command. `audit-fix` takes at most 5, undoes a fix that fails the tests and stops there. [Compound](https://github.com/EveryInc/compound-engineering-plugin/blob/main/skills/lfg/references/review-followup.md): clear fixes before the pull request, the rest listed in it. [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-build/step-04-review.md): trivial ones before the commit. GSD and BMAD leave faults that were there before. Anthropic's `feature-dev` asks each time | One batch and no second one, as in Superpowers. Undo and stop at the first failure, as in GSD. Ours alone: the main change is live first, because this loop goes live itself where theirs end at a merge or pull request. Old faults are included when the fix is small, because the user expected that. If the round breaks or surprises twice, leave old ones out, as GSD and BMAD do |
| Who writes the tests (read 2026-12-28) | Superpowers: the builder, first. GSD: the builder, and an auditor who fills gaps and may not touch the code. Compound: a reviewer looks for tests that would pass on broken code. BMAD: a reviewer looks for gaps, and an optional module writes acceptance tests before the build | The builder, first. In a full change someone else adds what is missing |
| Overruling a reviewer (read 2026-12-28) | Superpowers: the main chat may, with every ruling written down, and "silent discards are forbidden". [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-build/step-04-review.md): it gives its own verdict on each finding, because the reviewer lacks the context, with evidence | It may, and tells the user before going live when the fault was called serious |
| A question in the middle of a build (read 2026-12-29) | [Superpowers](https://github.com/obra/superpowers/blob/main/skills/subagent-driven-development/SKILL.md): the builder may stop and ask at any time. The main chat decides and writes it down, and asks the person about four things only, because "a session parked on a question costs their whole day". GSD: the builder fixes and adds what is missing by itself, and stops for a big change in structure. The person decides, and a new builder goes on. [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-build/step-04-review.md): a finding that the request does not answer goes back to the person, and the code is thrown away and made again | The builder asks as in Superpowers, and the person decides more, but about what people notice and not about structure. Nobody waits for the answer as long as the rest can go live. The code stays, because one missing case rarely makes the rest wrong |
| Someone else reads the code | Superpowers after every task and at the end. Anthropic's plugin has separate reviewers | For a full change only, since 1.5 |
| Separate judge | Anthropic: worth its cost only when the task is beyond what the model does reliably alone | None for small, one pass for medium, repeated for full |
| Written plan between design and code | Superpowers, GSD, Spec Kit | None. Anthropic dropped the splitting into pieces with a newer model and kept the scoping, which is our brief |
| Flow before screens (read 2026-12-28) | [Compound](https://github.com/EveryInc/compound-engineering-plugin/blob/main/skills/ce-plan/references/agents/spec-flow-analyzer.md): an agent maps starts, decisions and endings, then turns each gap into a question with a default. [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmod-method/doc-templates/template-ux-epic.md): flows, then states and edge cases, then mockups. [GSD](https://github.com/open-gsd/gsd-core/blob/next/docs/features/spec-phase-edge-completeness-probe.md): a fixed list of edge cases per requirement. Superpowers: offers a picture when a flow is easier to see than to read | The same order as BMAD, and Compound's questions with a default. Done by the contact itself, because the answers come from the user |
| Asking the user (read 2026-12-28) | [Superpowers](https://github.com/obra/superpowers/blob/main/skills/brainstorming/SKILL.md): one at a time, only when the answer changes what gets built, what each choice trades off and a pick. For someone who talks about outcomes it makes the technical choices and says so. No file names unless they used them. [Compound](https://github.com/EveryInc/compound-engineering-plugin/blob/main/skills/ce-setup/references/communication.md): the question tool, each question makes sense on its own, each option says what happens. [GSD](https://github.com/open-gsd/gsd-core/blob/next/gsd-core/references/questioning.md): 2 to 4 options, plain text when the user wants to explain, never ask about technical experience | All of these. Ours alone: each option also says how hard it is to change later |
| Prototypes (read 2026-12-28) | [Superpowers](https://github.com/obra/superpowers/blob/main/skills/brainstorming/SKILL.md): a spike gets no tests or minimal ones and skips the plan and the review, and keeping it is a new request. [Matt Pocock's skills](https://github.com/mattpocock/skills/blob/main/skills/engineering/prototype/SKILL.md): no tests and no polish, and a [warning](https://github.com/mattpocock/skills/blob/main/docs/engineering/prototype.md) that a prototype of a whole app drifts into being the product. [BMAD](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/docs/scenarios/turn-a-prototype-into-a-product.md): no formal workflow, then a choice to keep, discard or drop, with a note of what it taught. [Compound](https://github.com/EveryInc/compound-engineering-plugin/blob/main/docs/guides/ce-prototype.md): as finished as the question needs, with the decisions kept in a file. [GSD](https://github.com/open-gsd/gsd-core/blob/next/gsd-core/workflows/spike.md): its spikes test edge cases too, and its normal builds are always for keeps. Anthropic: no rule found | As Superpowers and BMAD, with a note as in Compound. Ours alone: the flow and the screens are agreed first, because the author found that part the most useful. Against the drift: keeping it brings back every normal step, and the code is judged as if someone else wrote it |
| Outside skills | [Spec Kit](https://github.com/github/spec-kit/blob/main/docs/extensions/developing.md): commands before and after each step, optional or required, in a file per project. GSD: a list of skills per agent in the project's settings, handed over when the agent starts, a missing one skipped with a warning. BMAD: settings per workflow or agent, for a team or one person. Superpowers: no list, use any skill with even a 1% chance of fitting. Compound: its own checkers, picked by what the change touches | A list per step in plain words, with what each skill is for, as in Spec Kit and GSD. One list for all projects, where theirs are per project, because one person works across several. No settings file with conditions: Claude reads the "Use it for" column. Matching by description alone is the fallback, because with many skills installed Claude Code [leaves out some descriptions](https://code.claude.com/docs/en/skills) |
| Skills for a separate agent | GSD puts them in the agent's instructions. Claude Code can [load fixed ones at the start](https://code.claude.com/docs/en/sub-agents), named in the agent's own file | In the instructions. Naming them in the agent's file would put one person's choice in the package |
| Connected tools (read 2026-12-28) | BMAD: a list per project of where to read and where to publish, which asks before writing by default and keeps the project's files as the original. [Matt Pocock's skills](https://github.com/mattpocock/skills): one question at setup, the answer kept in the project. Compound: rules name the job and never the product, and the project's instructions say which tool. GSD: tools the project names come first, with a fallback when they are missing. Spec Kit: one step tied to GitHub. Superpowers: no rule found | One line in "This project", written when the user names a tool or answers a question. No question at setup and no settings file, because Claude mostly picks right. No list for all projects, because the right place differs per project |
| Versions | Git for each change | Git where the project has it, a dated copy where it does not |
| Strong wording ("you must", tables of excuses) | Superpowers | None: plain rules, a reminder hook, and cases to test them |

No independent test found so far shows that any of these harnesses beats Claude without one: a [search in October 2026](https://wider-group.com/blog/which-claude-code-framework) came up empty, and the public comparisons are single tasks. So a rule is copied because its reason holds here, and never only because the harness is popular.

One change at a time, as Anthropic advises: after cutting a lot at once they could not tell which part had mattered.

The words for the parts come from [Fowler's site](https://martinfowler.com/articles/harness-engineering.html): guides steer before the work, sensors check after it, and each is either run by a program or judged by a model.

A line in CLAUDE.md was not enough to start it in a switched-on project: on 2026-12-27 one of four small requests still skipped it after the line was made firm. So a hook repeats it next to each message, as GSD does with its own optional hooks. The line was taken out in 1.16, because it still said on after the loop was switched off. So was the rule to keep to another planning system: the loop is only read when it is on or called, and without the line 2 of 3 practice chats left it for an old `.planning/` folder. With both gone, 3 of 3 used the loop.

## What is known about loops that learn

Read as abstracts on 2026-12-27, before the author's own log of surprises started.

- [Learned rules, admitted by a second agent, gave no measurable gain](https://arxiv.org/abs/2611.29727) over 880 changes. Too few review comments to learn from was one cause.
- [Instruction files more than triple over their life](https://arxiv.org/abs/2608.11095), because nobody dares to delete a rule whose reason is gone. Keeping the reason next to it stopped nearly all of that growth in tests.
- [Gains kept building only when each change was checked for making older things worse](https://arxiv.org/abs/2607.14004).
- GSD writes lessons per phase and shows a repeat to the person after 3 sightings. Everything Claude Code watches every action and scores what it learns by itself.

## Why it is split into loop, project and person

The Job Desk is only the first project, so the loop has to stay general. Version 1.0 carried copies of three Job Desk scripts, assumed every product has screens, and gave project facts no fixed place. The scripts went back to the project, because a general version would be guesswork with one user of it. Write a shared one when a second project with screens needs it.

## When to move up to one file per task, and after that a board

Any of these happening again and again (the numbers are guesses):
1. More than 3 items in progress across chats.
2. Chats repeat or overwrite each other's work.
3. `WORK.md` will not stay short.
4. Items block each other in chains.
