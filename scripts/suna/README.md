# LPP agents on suna

From 2026-12-06 the agents of this repository run on `suna` in tmux, in the Dropbox copy `~/Dropbox/Curr_Projects/LPP`. A supervisor runs the workers and referees and pushes to GitHub. The supervisor's brief is [notes/2026-12-06-suna-supervisor-brief.md](../../notes/2026-12-06-suna-supervisor-brief.md), and the current agents and their tasks are listed in [work/numerics-busemann-brownian/README.md](../../work/numerics-busemann-brownian/README.md), section "Agents and where they run".

**Wind-down, 2026-12-07.** All sessions were stopped at about 10:45 EST at Ahmed's request. The state, the handoffs and the commands to restart are in [PROGRESS.md](../../PROGRESS.md#state-at-wind-down-2026-12-07).

## Sessions

| tmux session | Script | What it is |
|---|---|---|
| `lpp-supervisor` | `run-supervisor.sh` | Claude Opus 5.5 at effort xhigh: runs the workers and referees, reviews their output, keeps the READMEs current, commits and pushes |
| `lpp-carbon` | `run-carbon.sh <folder>` | agy worker, Gemini 4 Carbon (`gemini-4-carbon-high`) at effort high, on the brief `<folder>/PROMPT.md`; the worker from 2026-12-07 08:41 |
| `lpp-opus` | `run-opus-worker.sh <folder>` | A second worker, Claude Opus 5.5 at effort xhigh, on the brief `<folder>/PROMPT.md`, from 2026-12-07 09:18 under the [primary-goal addendum](../../notes/2026-12-07-supervisor-addendum-primary-goal.md); it runs inside `<folder>` so that `resume` finds its own conversation |
| `lpp-neon` | `run-neon.sh <folder>` | Retired 2026-12-07 08:41 at Ahmed's request: agy worker, Gemini 4 Neon at effort xhigh. Do not restart it |
| `lpp-referee-<name>` | `run-referee.sh <brief>` | A referee in a fresh context, Claude Opus 5.5 at effort xhigh, started by the supervisor |
| `lpp-heartbeat` | `heartbeat.sh` | Types a round request into `lpp-supervisor` every 30 minutes |
| `lpp-autopush` | `autopush.sh` | Backstop: commits and pushes the agent folders every 45 minutes; log in `~/.local/share/lpp-autopush.log` |

`common.sh` holds the shared paths and the environment that agy needs to sign in from inside tmux.

Referee briefs are in [briefs/](briefs/), one file per referee, named by date and referee letter. A brief gives the referee the report, the cited sources and the rules, and lists the files it must not open.

## Commands

- Look at a session without attaching: `tmux capture-pane -p -t lpp-supervisor | tail -40`.
- Attach: `ssh -t suna tmux attach -t lpp-supervisor`, then detach with Ctrl-b d.
- Restart a stopped agent in the same conversation: inside its session run `bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-supervisor.sh resume`, `run-carbon.sh <folder> resume`, or `run-opus-worker.sh <folder> resume`.
- Stop everything: `for s in lpp-heartbeat lpp-autopush lpp-carbon lpp-opus lpp-supervisor; do tmux kill-session -t $s; done`, plus any `lpp-referee-*`.

Worker task folders stay under `work/numerics-busemann-brownian/neon-open-questions/`, whatever the worker's model, so that the ignore rules for `.build/` and the backup push of `autopush.sh` cover them. `run-carbon.sh` tells a new conversation to read an existing `log.md` and `REPORT.md` first, so it can take over a task another worker began.
