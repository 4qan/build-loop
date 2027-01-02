# Build loop

Build loop is a plugin and [Agent Skills](https://agentskills.io) package that takes a software change from idea to live. You describe what you want in plain words and agree on how it should work, and your coding agent takes care of building it, testing it and switching it on. [Claude Code](https://code.claude.com/docs) is the primary, tested integration. Other coding agents can try the same workflow through its portable [Agent Skills](https://agentskills.io).

I'm a product manager, and I wanted to ask for a change the way I would ask a small agency. Many tools for this expect you to review a technical plan or know which command comes next. I would rather decide what the product should do and leave the rest to the agent.

## How it works

![How a request moves through the loop](how-it-works.svg)

1. **The agent sizes the request.** It looks at what the change would touch, and tells you how much care it will take and why. A new word on a button is a quick fix, while a change to payments goes through every step.
2. **You agree on it before there is any code.** For a new feature you first see the flow and what can go wrong in it, and then the screens, all on one canvas (an artifact where your client supports them, or a local web page). Questions come one at a time with a recommendation, and you don't need to be technical to answer them.
3. **One agent builds it and another one tests it.** The tester uses your product like a person would and never sees the code, because agents tend to go easy on their own work. Small changes skip this step.
4. **It goes live with a way back.** The agent asks you first when the change could do harm, when other people use the product, when it can't be undone, or when saved data changes shape.
5. **It writes down what changed.** In a project that uses the loop for everything, the notes cover how each feature works, what changed and why, and what comes next, so a new chat can pick up from there.

There are two more pictures if you want the details: [how a request is sorted](how-it-works-sorting.svg) and [how a change is built and checked](how-it-works-building.svg).

## How it differs from other harnesses

Much of the structure comes from tools like [Superpowers](https://github.com/obra/superpowers) and [GSD](https://github.com/open-gsd/gsd-core). These are the main differences:

- **You approve the flow and the screens.** Superpowers, GSD and Spec Kit write a technical plan before the code. Build loop skips that plan.
- **It goes all the way to live.** Superpowers and GSD finish with a merge or a pull request, while Build loop also switches the change on and checks that it works there.
- **It starts when you ask.** In Claude Code, you can also turn it on for every software change in a project.

Which one makes sense depends on how you work:

| Use | When |
|---|---|
| **Build loop** | You work alone or almost alone, and you care more about what the product does than how the code is written |
| [Superpowers](https://github.com/obra/superpowers) | You want tests written before the code, and the code reviewed as each task is finished |
| [GSD](https://github.com/open-gsd/gsd-core) | You have a large project to plan and build in phases, over many sessions |
| [Spec Kit](https://github.com/github/spec-kit) | You want a written specification to lead the work, or you switch between coding agents |
| [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin) | You want a broad set of engineering skills, and a record of what each change taught you |
| [feature-dev](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/feature-dev) | You are adding a complex feature to existing code and want to choose between a few technical designs |

Build loop is also not made for a team that works through pull requests. The reasoning behind each rule is in [WHY.md](WHY.md).

## Install

### Claude Code

Run these in a Claude Code chat:

```
/plugin marketplace add 4qan/build-loop
/plugin install build-loop@furqan-loop
```

To update later, run these in a terminal and start a new chat:

```
claude plugin marketplace update furqan-loop
claude plugin update build-loop@furqan-loop
```

Already using Build Loop in Claude Code? Update the plugin as usual. Existing projects can keep their `CLAUDE.md` and `.claude/build-loop.json`; there is no migration or setup to repeat.

### Other coding agents (preview)

If your agent supports [Agent Plugins](https://agent-plugins.org), use its plugin installer with this repository. Otherwise, keep a local copy of the repository and point the agent to it. Keep the folder layout intact so it can find the setup instructions and worker prompts.

Try this on a practice project first:

> Read `skills/build-loop/SKILL.md` from my local copy of Build Loop and follow it for this request: change the Save button label to Keep.

If the plugin is installed, invoke its `build-loop` skill directly instead. To set up shared project notes, invoke `project-setup` or point the agent to `skills/project-setup/SKILL.md`.

Only Claude Code has automatic reminders, including after a long chat is summarized. In other agents, start the skill explicitly. Separate workers and browser testing depend on what the agent can access. Other agents haven’t been tested end to end.

### Browser for testing web pages

To test web pages, your agent also needs a browser it can control. The [Playwright MCP server](https://github.com/microsoft/playwright-mcp) works across agents, and the Claude app has one built in.

## Use it

- **For one request,** mention it in your message, e.g. "use the build loop: add a dark mode".
- **For several changes,** put them in one message. The agent sizes each one and proposes what to combine, what comes first and what can be built at the same time. You approve that or change it, and then it starts.
- **In more than one chat,** go ahead. In a project that uses the loop for everything, the agent tells you when another chat is already changing the same thing. Before a change goes live, it checks whether something else went live in the meantime, so that one chat does not undo the other.
- **For a whole project,** say "set up the build loop here". In Claude Code, every software change in that project then goes through it, until you say "turn off the build loop here". In other agents, still start the loop explicitly.
- **To try out an idea,** ask for a prototype, e.g. "use the build loop: prototype a gift box page". You still agree on the flow and the screens, but the build is much lighter and nothing gets sent, paid or changed for real.
- **To add your own skills,** say something like "add my-react-skill to the build loop", and the agent adds it to the step where it fits.

The loop can also use tools you have connected to your agent, such as a database. It is told to ask before it changes anything there, but nothing physically stops it, so use read-only access for anything that must never change by accident.

## License

[MIT](LICENSE)
