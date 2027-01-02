# The build loop

This repo is the loop itself: the way a coding agent (Claude Code first, plus other Agent-Skills agents) takes a software request from idea to finished, in any project. The loop is not switched on here. Its steps are for products, and the ones below are for the loop.

@README.md

## One contact

The user talks to you in plain words. You run every command and come back with the result, or the one decision only they can make. Challenge an idea before you add it: the loop is small on purpose, and most ideas should end as "not yet".

When there is a `WORK.md`, it is the shared memory between chats. Update it in the same turn that something is decided, started or finished, and remove what is done.

## Changing the loop

1. Read the file you will change and its reasons in `WHY.md`. Then look at how the leading harnesses handle the same thing, in their own files and as they are today: Superpowers, Anthropic's own plugins and articles, GSD, and one more that fits. Follow the shared pattern at our scale. Where we differ, say so and put the reason in `WHY.md`.
2. Rewrite the rule where it lives. Rules in `skills/`, `agents/` and `hooks/` name no project and no person. In `skills/` and the bodies of `agents/*.md`, name actions instead of Claude-only tool, model or path names; keep Claude-specific `tools:`/`model:` frontmatter in `agents/*.md` and Claude hooks in `hooks/`.
3. When Claude Code reads the plugin from this folder, every edit counts at once in all projects. Finish and test in one go.
4. Test with `sh tests/called.sh`, `claude plugin validate .`, the made-up cases in `tests/cases.md`, and `tests/ask.py` with a few plain requests: one that should follow the new rule and one that should not. Add a case for a new rule.
5. Put the reason in `WHY.md` in one row. When the flow changed, redraw the pictures it touches with the `archify` skill: `how-it-works` (the overview), `how-it-works-sorting` and `how-it-works-building`, each as `.json`, `.html` and `.svg`. The README shows `how-it-works.svg`, so cut the text list under the drawing from that one.

## Releasing

1. Raise the version in `.claude-plugin/plugin.json` and `plugin.json` and add an entry at the top of `CHANGELOG.md`: for the person using it, what the problem was and what happens now. Figures and stories from one project or from our own trials belong in `WHY.md`.
2. Look for private details in everything that would go public: the changed lines, the pictures, the commit messages and the release text. That means names of people, clients and their projects, email addresses, paths on this computer, passwords and keys. Read it yourself as well as searching for it. Take out what you find before the commit, because someone can keep a copy of what was public once.
3. Commit and tag it with the same number, such as `1.6`.
4. Ask before publishing, and say what the check found. Then push the commit and the tag, and make a GitHub release from that entry.
