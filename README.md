# Autodocs

**An OpenCode skill that keeps a project's documentation alive — and won't let a task finish without it.**

[Русская версия](README.ru.md)

I built Autodocs because every coding agent I tried had the same failure mode: it wrote the
code, ran the tests, sent a nice report — and left no memory in the repository. The next
session started from zero. The README didn't know what changed. There was no task list, no
decision log, no answer to "why is this code like this?".

Autodocs makes documentation part of the definition of done. Four small files in `docs/`,
updated in the same task as the code, plus a hard gate in `AGENTS.md` so the agent cannot
quietly skip them.

## The problem

A normal agent task ends with a diff and a chat message. Both disappear. What survives is
whatever someone wrote down in the repository.

Without that, every new session repeats the same work:

- the agent re-reads the code to understand the current state;
- nobody remembers why a library or a workaround was chosen;
- finished work is not visible, so it gets re-done;
- the next person cannot tell what the project is trying to achieve.

Hiring a better model does not fix this. Memory has to live in files.

## What it does

Autodocs keeps four files, each with one job:

| File | What it stores |
|---|---|
| `docs/PROJECT.md` | Goals, current state, architecture, run commands, dependencies, known risks |
| `docs/TASKS.md` | `TODO` / `DOING` / `DONE` tasks with `T-001` IDs and links to plans |
| `docs/CHANGELOG.md` | Every change: date, task ID, what, why, files, verification |
| `docs/DECISIONS.md` | Non-trivial choices: context, decision, alternatives, consequences |

On the first task in a project without docs, the agent creates all four from templates. It
does not invent history: unknown sections say "not recorded yet".

## The gate

The important part is not the templates. It is the rule that the agent cannot finish a
coding task without touching them.

If a task changed any file outside `docs/`, the agent must update the docs and end its
final message with one of these lines:

```text
Документация: docs/CHANGELOG.md, docs/TASKS.md
Документация: не применимо — <reason>
```

No line, no finished task — even if the code works and the tests are green.

The line is in Russian because the skill writes documentation in Russian. Keep the exact
prefix `Документация:` so the gate stays visible and greppable.

The gate also closes the usual excuses: a folder in `/tmp`, a "temporary" or "test"
project, "just give me a short answer", "only change this one file", and delegation to a
subagent. A subagent that changed files must run the gate itself.

## Install

```bash
git clone https://github.com/Vlad175cm/autodocs.git
cd autodocs
./install.sh
```

The script links the repository to `~/.config/opencode/skills/autodocs`:

```text
~/.config/opencode/skills/autodocs -> /path/to/autodocs
```

Then add the gate to your global `AGENTS.md`. The repository ships it as
[`AGENTS.snippet.md`](AGENTS.snippet.md):

```bash
cat AGENTS.snippet.md
```

Paste the block into `~/.config/opencode/AGENTS.md`, or let the script do it with a backup:

```bash
./install.sh --with-agents
```

Options:

```text
./install.sh [target] [--force] [--with-agents]
```

- `target` — custom install path for the symlink.
- `--force` — replace an existing non-symlink directory at the target.
- `--with-agents` — append the gate to `~/.config/opencode/AGENTS.md`, keeping a timestamped backup.

`install.sh` never edits `AGENTS.md` without `--with-agents`.

## Use

Ask the agent for a task as usual. If it changed files, it will create or update the docs
and end with the `Документация:` line.

A typical changelog entry looks like this:

```markdown
### 2026-12-13 — T-001 — Add multiply

Что: `multiply(a, b)` in `calc.py` and a test for it.
Зачем: the calculator needs multiplication.
Файлы: `calc.py`, `test_calc.py`.
Проверка: `pytest -q` → 3 passed.
```

The skill also keeps the docs from turning into a dump:

- small changes get one changelog line, not a rewritten novel;
- `DONE` tasks older than 30 days move to `docs/archive/TASKS-YYYY-MM.md`;
- `CHANGELOG.md` stays in monthly sections, newest first;
- `README.md`, `docs/plans/` and the personal `~/ai-devlog` are not duplicated.

## What's inside

```text
autodocs/
├── SKILL.md                  # the rules the agent loads
├── references/templates.md   # templates for the four files, IDs, archive
├── install.sh                # symlink + optional AGENTS.md block
├── AGENTS.snippet.md         # ready-to-paste gate
├── README.md                 # this file
├── README.ru.md              # Russian version
├── LICENSE
└── docs/                     # this project follows its own rule
    ├── PROJECT.md
    ├── TASKS.md
    ├── CHANGELOG.md
    ├── DECISIONS.md
    └── plans/
```

## Compatibility

I tested Autodocs with OpenCode. The rules are plain Markdown and the gate lives in
`AGENTS.md`, so other agents that read that file may work too — but I have not tested
Claude Code, Codex, or anything else. Treat them as "probably, untested".

## Tested

Autodocs was built with the skill-writing loop: baseline runs without the skill, then
pressure runs with it, then closing the loopholes the agents found.

- 5/5 runs created all four files and the `Документация:` line.
- 3/3 continuation runs added a second task without duplicating or overwriting history.
- A three-task end-to-end run (feature, behavior change, rename) produced a consistent
  `T-001`–`T-003` history, three changelog entries and three decisions.

Raw test logs and local paths are deliberately not in this repository.

## Why these choices

**Four files, not one.** One `PROJECT.md` becomes a dump and conflicts on every edit.
Separate files give each fact one home: state, tasks, history, decisions.

**A gate, not advice.** "Please keep docs updated" is ignored under pressure. A required
line in the final answer is visible immediately, even to someone who does not read the diff.

**One line is enough for a small change.** Requiring four rewritten files for a typo makes
the agent skip all of them. Bootstrap creates the four files; after that, update only what
changed.

**Docs live in the repository.** Chat history, a personal devlog and a commit message are
useful, but none of them is read by the next session.

## License

MIT. See [LICENSE](LICENSE).

— Vladislav ([@Vlad175cm](https://github.com/Vlad175cm))
