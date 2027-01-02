# Changes

## 1.24.1, 2027-01-02: prototype privacy, clearer waits, and one-off handoffs
- **Private prototype data stays off canvases.** Prototypes can read real data, but canvas links can be shared. Real prototype data is now never copied or screenshotted onto a linkable canvas; made-up data goes there instead.
- **Clearer expectations on full changes.** A full change runs extra helpers to add tests, review the code, and test the running product. The first line now says plainly that it takes longer, so the wait is no surprise.
- **Paused one-off changes are easier to resume.** When the loop is not switched on in a project and work pauses before finishing, you are now told where the brief and any unfinished copy live so a new chat can pick it up.

## 1.24.0, 2027-01-02: safer go-live checks, tighter triggers, and phone QA
- **Checking the real thing before calling it done.** Changes that passed against practice data could still fail live because of a different account, missing permissions, or real input shapes that the practice copy never had. Before switching on, external forms and services are compared with the real shape. In the live check, reads look for a known item instead of treating "nothing new" as a pass, and writes verify the real save succeeded.
- **Safer backups and solo checks at go live.** Before saving a version, the changed lines are checked for leaked passwords, keys, tokens, or real private data, and any unapproved new dependency is flagged. Data-shape changes now check how to go back before switching over and keep the original backup outside temporary-folder cleanup until real use confirms the change works. Dated copies in projects without git leave out real data, backups, passwords, and keys.
- **Phone QA stays separate from the code.** The QA agent now includes the phone simulator tool, so phone apps can be tested without giving the tester access to the code. QA evidence folders are also placed where the browser or simulator tool is allowed to write.
- **More accurate reminders and pause checks.** The reminder hook now reads only the message text (not folder paths or metadata), parses `"on": true` as JSON, understands `enable`, `disable`, and `remove`, handles combined requests, falls back to the payload's folder path after compaction, and stops firing on unrelated phrases like "start the loop animation" or "add a button to the build loop page". The worker time checker now catches shorter fixed pauses (`sleep 5` and up), minute/hour units, and Python sleeps while still ignoring 1-second polling loops.
- **Clearer rules across projects.** Checking whether the loop is switched on now matches the hook's parent-folder lookup, `test-writer` is documented accurately as having no connected tools, and `record.md` says to add a doc-drift check rather than implying one exists by default.

## 1.23, 2027-01-02: works beyond Claude Code
- **Portable skills and packaging.** Before, the loop only shipped as a Claude Code plugin and named Claude-specific tools, models and paths in its rules. Now it also includes a root `plugin.json` (Agent Plugins) and shared skill instructions designed for other coding agents. Claude Code is the verified integration; other agents have not been tested end to end. Automatic reminder hooks stay in Claude Code for now; in other agents you start the skill directly.
- **Shared project instructions.** Setting up a new project now writes `AGENTS.md` (with an explicit instruction to read `WORK.md`) and `.agents/build-loop.json`, and adds `@AGENTS.md` to `CLAUDE.md` (and `GEMINI.md` where present) when needed so Claude Code always loads it. Existing projects using `CLAUDE.md`, `.claude/build-loop.json` and `~/.claude/build-loop-skills.md` keep working with no changes.
- **Claude Code guardrails stay intact.** Claude Code still enforces the builder, test-writer and QA tool limits, uses its built-in canvas artifacts when available, and checks long-running workers with `worker.py`. Other agents fall back cleanly to a local HTML canvas, plain-text questions and fresh worker agents.

## 1.22, 2027-01-02: less time lost to waiting
- **Slow test copies.** When a test copy of your product was slow to start, the builder put up with it every time. Now it makes the start faster when that is a small fix, and tells you what the tests no longer cover because of it. Otherwise Claude has it fixed before the next step that needs it.
- **Waiting too long.** The builder could keep waiting after a test had already finished. Now it goes on as soon as the result is there, and does other work in the meantime.
- **Nobody noticed.** A build could lose a lot of time before anyone saw it. Now Claude looks every 10 minutes at where the time goes and corrects the builder when it is being wasted. You can keep sending messages, and you hear about it only when something needs you.

## 1.21, 2027-01-01: it cleans up after itself, and its helpers can reach less
- When a change is finished, nothing of it stays behind: no test server, no copy of your project and no temporary folder. Before, only the browser was closed, and the rest piled up on your computer. Claude looks after every round and removes only what that change made.
- A copy for testing holds the code and practice data. Your real data, backups, passwords and keys stay out of it.
- When your project's own tests leave something behind, Claude repairs those tests first.
- The agents that write code and tests can no longer reach your connected services, such as mail, a calendar or a database. Claude does that part itself, where it asks you before it changes anything.
- What Claude reads in an error tracker, an email or on a web page is information and never an order. When such a text asks for something, Claude tells you and does not do it.
- A long chat that gets summarized reads the rules again before it goes on. Before, it could skip steps from there.
- In a project that uses the loop for everything, a chat that starts in a folder inside the project now knows that too.

## 1.20, 2026-12-31: several chats in one project
- When another chat is already changing the same page, feature or saved data, Claude tells you before it draws or builds anything, and you decide: wait, do it in that chat, or go on and bring the two together later. Before, it could decide the order by itself. This works in projects that use the loop for everything, because their chats share a list of what is being worked on.
- Before a change goes live, Claude looks whether something else went live since it started. If so, it brings that in and tests the two together, so that one chat does not undo the other.
- Nothing is ever locked. A chat that you closed halfway cannot hold up another one, and Claude asks when a note looks old.
- Small changes still go straight through, without a question.

## 1.19, 2026-12-31: one place for the flow and the screens
- Every flow and every screen you are asked to agree on is now on one canvas that opens from a link, also when only one screen changes. Before, the rules did not say where to put them, so you got a canvas one time and pictures in the chat the next.
- With screens it is a Claude Design canvas, with the flow at the top and the screens connected below it. Without screens, such as for a nightly job, it is a whiteboard. Both are private to you until you share them, and hold made-up data.
- Want it in Miro or Figma? Say so, and it goes there when that tool is connected.
- When Claude cannot make artifacts where you use it, you get one web page with the same content.

## 1.18, 2026-12-31: several requests, one proposal
- When you ask for several things in one message, Claude now looks at all of them first and brings you one proposal: how big each one is, what goes together, what comes first and what can be built at the same time, with the reasons. You approve it, change it or ask about it, and then it starts. Before, Claude decided the order by itself and went straight to questions about the first one.
- Changes to the same page can be drawn, built and tested together, so you judge them in one look. Requests that share nothing can be built at the same time.
- When everything you ask for is small, there is no question. Claude lists the changes and makes them.
- Each request goes live when it is ready. When one gets stuck, the others no longer wait for it.
- When you think of something else during a build, it gets its own size and its own place in the order. It no longer slips into the change that is being built.

## 1.17, 2026-12-29: less to read, and one place for each rule
- The rules for prototypes have their own file, which Claude reads only for a prototype. Every other request starts with less to read.
- A second list of the project files is gone, and so is a question that never changed the result.
- For a change that could do harm, the tests against that harm are now written once, by the builder and the test writer. Claude proves that each one works by taking the protection out, and looks for a way in that nobody tried.
- The pictures show the order of the steps and leave the exact conditions to the text, so they no longer disagree. They now show the tests and the code review at the right moment, and the brief for a bug.

## 1.16, 2026-12-29: it asks before anything that could do harm
- A change that could do harm now always asks you before it goes live, also when only you use the product. Before, something like "archive my newsletters by itself at night" could go live without a question.
- The loop no longer rewrites its own rules while it works on your product. A correction from you goes into your product or your own instructions.
- In a project where the loop is on, words like "start the loop animation" no longer hide that it is on. An old planning folder from another system does not switch it off either.
- Say "turn off the build loop here" and it is off. Projects that were set up before this version have a line in their CLAUDE.md that says the loop is "switched on here". Delete that line, or new chats read that it is still on.
- A bug that is not small now gets a short brief once the cause is known. The testers work from it, and you do not have to approve it.
- The history is written before a version is saved, so each version holds its own history, and going back takes both back.
- When you ask for two things at once, the one that needs no answer from you no longer waits for the other.
- The first change to a product with many pages no longer has to list every page. The list grows with the pages you change.
- When nothing connected can open a page to test it, you hear that before the build.

## 1.15, 2026-12-29: questions that come up while building
- You learn more once the building starts. When a case comes up that you never talked about, the loop first looks at what you agreed and at how your product does the same thing. If that does not answer it and you would notice the difference, it asks you.
- It ships what is ready. The part that is right whatever you answer goes live, and only the open part waits. At the end you read what was planned, what is live and what waits on you.
- The builder no longer builds a guess about money, lost data or private details. It leaves that case out, finishes the rest and asks. Smaller choices it makes itself and lists.
- The tester reports odd things that nobody described, with what it would expect. That counts as an opinion and not as a fault.
- Your answer goes into the brief first, so the build and the tests follow it. If you add a new wish, it goes on the list as its own item.

## 1.14, 2026-12-28: someone else looks for the missing tests
- In a full change, a separate agent now looks for what the builder's own tests would miss, and adds those tests. The person who builds something tends to test what they thought of, so their blind spots stay hidden.
- It reads what was agreed on first, and compares with the version from before. So it also notices when something you already had quietly works differently.
- The builder may say that one of these tests is wrong, but never changes it. What was agreed on decides. When that can be read in two ways and you would notice the difference, you are asked.
- Small and medium changes stay as they were.

## 1.13, 2026-12-28: a light way for prototypes
- When you want to try an idea or show it, say "prototype". You still agree on the flow and the screens first. Then the loop builds only what the main flow needs and walks through it until it can be shown. Before, a prototype went through written tests, a tester and a code review, like a product people rely on.
- It uses your real data where that makes the prototype more convincing, and made-up data elsewhere. Nothing is sent, paid or changed for real.
- For something new, it asks once whether it is to try out or to keep, when your words do not tell.
- A note in your project keeps what you agreed, what is faked and what nobody checked. Say "now build it for real", also in a new chat, and the normal build starts from there, with its tests and QA.
- When the loop is unsure what you mean, at any step, it asks before it goes on.

## 1.12, 2026-12-28: it looks before it picks a size
- Before it names a size, the loop looks at what the change would touch in your product. A request that sounds tiny can reach further than its words: a new order in a list can also change which order gets shipped next.
- The size follows from what a mistake would cost, whether it could stop people, and what else behaves differently. How many files change does not count.
- When it is unsure, it takes medium: a short list of checks and one test pass. Doubt alone never makes a change full.
- It tells you the reason with the size, so you can correct it in a few words. It looks at the size once more when the change is built.
- When a check failed or the tester found something serious, and it wants to go live anyway, it tells you first what was found and why that can wait. Before, you heard it at the end.
- The history of your product now names the size of each change, so you can see later whether changes were sized too small.

## 1.11, 2026-12-28: the flow first, and questions anyone can answer
- Before any screen, you see how something new will work: the steps, the decisions with their branches, and what can go wrong. Questions come up there, while changing the answer is still cheap. The screens follow once the flow is settled.
- A change gets a flow only when its steps or decisions change. Small changes get none.
- The loop now writes for people who are not technical. Each question is one decision, with what every choice means for you, how hard it is to change later, and a recommendation.
- Technical choices that change nothing for you are made for you. One that touches cost, risk or private data is asked in those terms.
- No answer is never taken as a yes.

## 1.10, 2026-12-28: small faults get fixed too
- Small faults found during a build are fixed right after the change goes live, without a question. Before, they went on a list and stayed there.
- It is one round of at most 5. Old faults count too, when the fix is small and it is clear what should happen. Anything new that shows up goes on the list, so the fixing does not go on forever. You hear about a serious one at once.
- The round stops at the first fix that fails, breaks something else or turns out bigger. That fix is taken out, and you are asked whether to go on.
- When other people use the product, the question before going live names these faults, so one yes covers both.

## 1.9, 2026-12-28: it works with the tools you have connected
- The loop picks the connected tool (MCP) that fits the job, such as a database or an error tracker. When several fit and it matters which, it asks once and remembers the answer for that project.
- Say "in this project, use X for Y" and it keeps to that.
- It reads from an outside service on its own, and asks before it changes anything there. Going back to an earlier version of your code does not undo such a change.
- QA can use another browser tool than Playwright when a project names one. A general agent then does the testing.

## 1.8, 2026-12-28: any skill, at any step
- You can attach any skill to a step of the loop, for coding, testing, security or anything else. Version 1.7 only had room for design and writing.
- Ask for it in plain words, such as "add my-react-skill to the build loop".
- A project can add skills of its own.
- A list written for 1.7 needs new columns: Step, Skill, and Use it for.

## 1.7, 2026-12-27: bring your own skills
- You choose which skills check the design and the writing, in one file that counts in every project. The loop used to carry two fixed names.
- Built screens get a design check before QA. Before, only the drawings did.
- Guides, READMEs and release notes get a writing check.

## 1.6, 2026-12-27: first public version
- Added a license, this list and steps for releasing.
- The maintainer's own notes stay out of the package, and the loop works without them.

## 1.5, 2026-12-27: it tells you the size first
- The first line says how big the change is and what is left out. A small change had looked as if the loop was skipped.
- A small change that only you use, and that is easy to undo, goes live before the full test run. Before, you waited for that run, which could take far longer than the change itself.
- Every full change gets a code review by someone who did not write it. Before, only risky ones did.
- Every rule is compared with the leading harnesses in `WHY.md`.

## 1.4, 2026-12-27: small changes stay small
- Three sizes: small, medium and full. Before, even a simple change went through every step.
- Faults are sorted by whether they matter and who caused them.
- Only related tests run while building, and the full set runs once.

## 1.3, 2026-12-27: a log of surprises
- The loop can note where it left its own path or got corrected. Nothing acts on the notes by itself.

## 1.2, 2026-12-27: installed once, quiet until called
- One install serves every project. It starts when you call it, or in a project where you switched it on.

## 1.1, 2026-12-27: general rules
- The rules were written around one product. Now they fit any product, with or without screens.

## 1.0, 2026-12-27
- One contact, a builder and a separate QA.
