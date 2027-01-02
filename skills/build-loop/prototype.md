# A prototype

It answers a question, such as whether people would want this. It has to hold up when it is shown, and no further.

- **Say it first,** as you would the size: it is a prototype, the main flow will work, and nobody writes tests or checks the rest.
- **Flow and Show** go as for a full change, because this is where an idea is decided. When the screens already answer the question, say that they can stop here.
- **Build** only what the main flow needs, through the `builder` or yourself, and say in the instructions that it is a prototype. Keep it apart from anything in use: its own folder, branch or copy.
- **Data:** decide for each part. Read the real data where you can reach it and it makes the prototype more convincing. Make data up where there is none, and where they said that people will see the prototype who should not see the real data. When the real data holds private details and you cannot tell who will see the prototype, ask. Read private data from where it is, so that no copy of it gets into the prototype's files or a saved version. Never copy or screenshot real prototype data onto a linkable canvas artifact; use made-up data there. Whatever would change real records, send or pay goes to a copy or a stand-in.
- **Check:** walk through the main flow yourself in the running prototype, from start to end, and compare it with the screens they agreed to. Fix what breaks or looks broken there, until it can be shown. When they will show it to others, walk the paths they plan to show too. Do not look for more. What you notice on the way goes in the note.
- **Leave nothing behind** counts here too. Only the prototype itself stays.
- **Hand it over** with how to open it, what is real, what is faked and what nobody checked. Save it as a version when the project uses git.
- **Write the note** from the template below, before you hand it over, and bring it up to date with every change. It is how another chat carries on.
- **A change to a prototype** is made the same way: change it, check that part and the main flow. When they drop it, write down what they learned.
- **To keep it** is a new request with its normal size, also when they only say that people will start using it, or that it must send, pay or change records for real. Say what that adds. Look for the note first, and ask which one when several fit. What they agreed to stands, so ask only about what the note leaves open or what they learned since. Judge the code as if someone else wrote it: reuse what is good and rebuild the rest. Replace what is faked, and turn "Not checked" into checks in the brief.

## The note

It takes the place of the brief. In a project that is switched on, save it as `design/briefs/<name>.md` and link it from an item "<name>: prototype" under In progress in `WORK.md`, which stays there until they keep it or drop it. In any other project, save it as `PROTOTYPE.md` in the prototype's folder, or in the project's root when it has none.

```
# <what it is>: prototype
Asked for: "<their words>"
To find out: <the question it answers>
Agreed: <the flow and the screens in a few lines, what was decided, and the link to the canvas. When it is a file, copy it into the project>
Code: <folder or branch, and how to start it>
Real: <data and services that are real>
Faked: <what is made up, or goes to a stand-in>
Not checked: <what can go wrong and was left alone, and the faults you saw>
Learned: <what they said after trying it>
```
