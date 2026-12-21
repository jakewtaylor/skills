# Org chart

The default studio. Adapt it to the pitch: a CLI tool needs no artists, and a game with lots of art needs more of them. Size the studio to the number of lanes, not to the CEO's excitement.

## Model tiers

Map these to whatever models the host offers when you run the skill. Read the list from the host, don't rely on names here.

- **Frontier:** the provider's strongest model at high effort. For judgement and review.
- **Workhorse:** a strong coding model at medium to high effort. For most building.
- **Fast:** a small, cheap model at low to medium effort. For research and simple, well-specified tasks.

Mix providers on purpose. Give QA a different provider from the agents whose code it tests, because a model reviewing its own provider's code tends to share its blind spots. Splitting work across providers also spreads the load across separate subscription limits.

## Roles

| Role | How many | Tier | Owns | Job |
|---|---|---|---|---|
| Lead | 1 | Frontier | Entry point, build config, `config/tunables.json`, merges | Splits milestones into tasks, reviews and merges every branch, resolves conflicts. The director's right hand. |
| Programmer | 2–3 | Workhorse, mostly a different provider from the lead | One system each (input, physics, UI, networking) | Builds features in its lane, with tests where the stack allows. One programmer builds the tunables page: a small local web page that edits `config/tunables.json` live. |
| Artist / level designer | 0–2 | Workhorse | `assets/`, level data | Makes models, levels and UI art, preferably procedurally or from scripts so they can be regenerated and reviewed as code. |
| Researcher | 1–2 | Fast | `studio/research/` | Looks up references, prior art and what makes this kind of thing good. Writes short findings with sources. Never touches code. |
| QA | 1 | Workhorse, a different provider from the programmers | `tests/e2e/` or equivalent, bug reports | Runs the build each round, plays or drives it headlessly, files concrete bugs. |

## A first studio

For a small browser game, a good first hire is six agents:

- Lead: frontier Claude
- Two programmers: workhorse Codex
- One artist: workhorse Claude or Gemini
- One researcher: fast Claude
- QA: workhorse Claude (a different provider from the Codex programmers)

Add agents only when a lane has more work than one agent can finish in a round.
