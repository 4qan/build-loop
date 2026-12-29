# Build loop

A small [Claude Code](https://code.claude.com/docs) plugin that takes a software request from idea to finished. You talk to one contact in plain words. It works out what kind of request it is and how much care it needs, agrees with you on what will change, and has it built and tested by separate agents.

I'm a product manager, and I built this because I wanted to ask for a change the way I would ask a small agency, without choosing agents, models or commands myself. It is a work in progress. So far it has one user and one product behind it, the Job Desk in [claude-job-pipeline](https://github.com/4qan/claude-job-pipeline).

![How a request moves through the loop](how-it-works.svg)

Two steps have a picture of their own:

<details>
<summary><b>Sorting and sizing:</b> what each kind and size of request goes through</summary>

![How a request is sorted and sized](how-it-works-sorting.svg)

</details>

<details>
<summary><b>Building and checking:</b> how skills and tools are picked, who tests what, and which faults get fixed</summary>

![How a change is built and checked](how-it-works-building.svg)

</details>

To click through the steps, download [how-it-works.html](how-it-works.html), [how-it-works-sorting.html](how-it-works-sorting.html) and [how-it-works-building.html](how-it-works-building.html) into the same folder and open the first one in a browser. "Sort the request" and "Build it" open the other two.

## How it works

1. **It sorts the request.** A question gets an answer. A bug is reproduced before anything is changed. An improvement is measured first. For a feature you first see how it works, with its branches and what can go wrong, then the screens, and only then is code written. A prototype gets the same start and a light build.
2. **It asks in plain words.** You need no technical knowledge. When it is unsure what you mean, it asks before it goes on. A question is one decision at a time, with what each choice means for you and which one it recommends. Technical choices that change nothing for you are made for you.
3. **It looks, picks a size and tells you why.** It first finds what the change would touch in your product. The first line you read says the size, the reason, what will happen and what is left out, and you can ask for another size. When it is unsure, it takes medium.

   | Size | For | What happens |
   |---|---|---|
   | Small | A mistake would cost nothing and stop nobody, such as a label or a color | Make it, test it, switch it on |
   | Medium | Everything in between | A brief of at most 5 checks, a builder, one QA pass |
   | Full | A new flow, a change to saved data, or anything that could do harm | Every step, more tests by someone who did not build it, a code review, and QA again after the fixes |

   **A prototype gets no size.** Say "prototype" or "I want to try this out", and after the screens it builds only what the main flow needs, walks through that flow and fixes what breaks there. There are no written tests, no QA and no code review. It uses your real data where that helps, and nothing is sent, paid or changed for real. A note in your project keeps what you agreed, what is faked and what nobody checked. When you say "now build it for real", also in a new chat, the normal build starts from that note.

4. **Separate agents build and test.** The QA agent uses the running product the way a person would and never sees the code. For a full change, another agent looks for what the builder's own tests would miss, and adds those tests.
5. **It sorts what QA finds.** Anything that loses data or stops someone's work gets fixed, whoever caused it. So does anything the change broke in normal use. Small faults do not hold the change back. When it goes live with something the tester called serious, it tells you first.
6. **It brings you what nobody planned for.** Building and testing turn up cases that you never talked about, such as canceling an order that is already half shipped. When your product already has the answer, it follows that. When the answer is yours, it ships the part that is right either way, keeps the rest out, and tells you what was planned, what is live and what waits on you. Your answer goes into the brief before anyone builds on it.
7. **It goes live with a way back,** and asks you first when it could do harm, other people use it, it cannot be undone, or saved data changes shape. Then it fixes the small faults in one round, without asking. When one turns out bigger than it looked, it stops, undoes that fix and asks whether to go on.
8. **It leaves a record.** What each feature does today, what changed and why, and what comes next are kept in your project, so a new chat can carry on.

## Install

You need Claude Code. In a chat, run:

```
/plugin marketplace add 4qan/build-loop
/plugin install build-loop@furqan-loop
```

It does not update by itself. To get a new version, run these in a terminal and then start a new chat:

```
claude plugin marketplace update furqan-loop
claude plugin update build-loop@furqan-loop
```

Testing a page also needs a browser that Claude can control. The [Playwright MCP server](https://github.com/microsoft/playwright-mcp) or the Claude app's own browser works right away. For another one, see [Connected tools](#connected-tools).

## Use

Nothing happens just because it is installed. There are two ways to start it:

| Way in | What happens |
|---|---|
| **For one request:** type `/build-loop:build-loop` and your request, or write "use the build loop" in your message | That request goes through the loop, in any project. It leaves none of its own files behind, except the note of a prototype |
| **For a whole project:** say "set up the build loop here" | From then on, every change to software in that project goes through it. Say "turn off the build loop here" to stop |

A short reminder runs next to each message to bring the loop in when you asked for it. It never blocks anything.

## Bring your own skills

You can attach any skill you have installed to a step of the loop, for coding, testing, security, design, writing or anything else. Say it in plain words, such as "add my-react-skill to the build loop", and Claude puts it at the right step.

| Step | A skill here |
|---|---|
| Reproduce | helps find the cause of a bug |
| Measure | measures how it is now, such as speed |
| Flow | helps work out or draw how it goes, with its branches |
| Show | shapes or checks what you are shown before the build |
| Brief | helps write down what must be true |
| Build | tells the builder how to write the code or its tests |
| Check | looks at the result before QA |
| Review | reads the code of a full change |
| Go live, Finish | helps with the release and what is written about it |

Your list is kept in `~/.claude/build-loop-skills.md` and counts in every project. A project can add skills of its own. This is an example with made-up names:

```
| Step | Skill | Use it for |
|---|---|---|
| Build | `my-react-skill` | React code |
| Review | `my-security-skill` | Sign-in, payments, private data |
| Show, Check | `my-design-skill` | Anything on a screen |
```

- A skill is used only when the change fits what it is for. Small changes use none.
- Without a list, the loop works as it is, and picks an installed skill for design and writing when one fits.
- QA gets no skills, because it tests as a person who only has the product.
- A skill that runs a whole process of its own, from plan to finished, does not fit inside a step.

## Connected tools

The loop also uses the tools you have connected through MCP servers, such as a database, an error tracker or a place for documents. You do not have to assign them:

- **It picks the one that fits.** When several fit and it matters which, it asks you once and keeps the answer in that project.
- **What you name comes first.** Say "in this project, use X for Y".
- **It asks before it changes anything in an outside service,** unless you said exactly what to change, or that it may write there. Reading needs no question.
- **For QA it uses Playwright or the Claude app's browser.** When a project names another browser tool, a general agent does the testing with it. That agent is told to leave the code closed, but it is able to open it.

These are instructions and no lock. For something that must never change by accident, such as a live database, connect it with read-only access.

## How it differs from other harnesses

I compared it rule by rule with [Superpowers](https://github.com/obra/superpowers), GSD, [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin) and Anthropic's feature-dev plugin, and most of the structure follows what they already do. [WHY.md](WHY.md) has the full comparison and the reason behind each rule.

**It may suit you when:**
- you work alone or nearly alone, on products that are easy to roll back
- you would rather decide what the product does than manage how it gets built
- you want small changes to stay quick. They skip the brief, the agents and QA, and go live before the full test run when you are the only user
- you want it to start only when you ask

**Something else will suit you better when:**
- you want a detailed technical plan to approve before the code. Superpowers, GSD and [Spec Kit](https://github.com/github/spec-kit) do that, and this loop leaves it out
- you want test-first work and a code review on every task. Superpowers is stricter there
- a whole team works through pull requests

I have not measured it against any of them, and I have found no independent test showing that one of these harnesses beats Claude Code on its own.

## What is still open

- The rules of 1.16 and 1.17 were tried on made-up requests that were only planned, and not yet on a real change. When no browser is connected for the test, the loop asked about it in 2 of 3 tries.
- What happens with a question in the middle of a build (1.15) was tried on one small made-up shop, and not yet on a real change.
- The prototype path (1.13) was tried on made-up requests and a one-page practice project, and not yet on a real idea.
- The new way of picking a size (1.12) was compared on 23 requests for two made-up products, and not yet on a real change.
- The search for missing tests in a full change (1.14) found nearly every planted fault in three small made-up products, and has not been tried on a real change.
- The medium size, version 1.5's rules, your own skills, connected tools and the round for small faults have been tried on made-up cases, and not yet on a real change.
- The flow before the screens and the new way of asking (1.11) have been tried on made-up requests, and not yet on a real change.
- It has not been used on a product without screens, although the steps for one are written.
- Whether it should ever block Claude, for example from calling something done while tests fail. For now it only reminds.

## Files

| Path | What it is |
|---|---|
| `skills/build-loop` | How each kind of request is handled, a prototype, and the shape of the record |
| `skills/project-setup` | Brings the loop into a project |
| `agents` | The builder, the test writer and QA |
| `hooks` | The reminder |
| `tests` | When the reminder speaks, what a new chat does with a request, and made-up cases for the rules |
| `WHY.md` | The evidence and the reasoning behind the rules |
| `CHANGELOG.md` | What changed in each version |

The loop never names a project in its rules. What is true for one product only stays in that product's own files.

## License

[MIT](LICENSE)
