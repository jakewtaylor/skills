# Matt Pocock's skills in the studio

The studio's process is built on [mattpocock/skills](https://github.com/mattpocock/skills). This file says how they're installed, which skill each phase uses, and who stands in for "the user" when a skill asks them something.

## Install

The studio uses Matt's skills as installed by this repo's `install.sh`, not his plugin. The script installs them from upstream into `~/.agents/skills` (which Claude Code and Codex both read) and patches the ones Matt marks user-only (`wayfinder`, `to-spec`, `to-tickets`, `implement-spec`, `implement`, `handoff`, `setup-matt-pocock-skills`) so agents can invoke them. Run it on every machine the studio runs on:

```sh
git clone git@github.com:jakewtaylor/skills.git && skills/install.sh
```

Don't also install Matt's plugin (`mattpocock-skills@...`) in Claude Code or Codex. It would add a second, unpatched copy of each skill, still user-only.

If an agent's Skill tool refuses one of these skills as user-only, the machine is running the plugin or an unpatched copy. Tell the CEO to run `install.sh` there.

Then run `setup-matt-pocock-skills` once per project repo. The director does this when it founds the studio.

## Which skill each phase uses

| Phase | Who | Skill |
|---|---|---|
| Found the studio | Director, with the CEO | `setup-matt-pocock-skills` |
| Discovery, large request | Product owner | `wayfinder`: chart the map, then work it one decision ticket per session |
| Discovery, small request | Product owner | `grilling` and `domain-modeling` (what `grill-with-docs` does) |
| Research ticket | Researcher | `research` |
| "How should it look or behave?" | Product owner or frontend | `prototype` |
| Spec | Product owner | `to-spec` |
| Tickets | Product owner | `to-tickets`, adding one `team:*` label per ticket |
| Build | Director runs it; implementers build each ticket | `implement-spec` (director), `tdd` (implementers) |
| Code review | A second agent from the owning team, on that team's paths | `code-review` |
| Verify | QA, as a black box | `tdd` for end-to-end tests, `diagnosing-bugs` |
| Bug | Builder that owns the code | `diagnosing-bugs` |
| Handover | Any agent being retired | `handoff`, written into the agent's log instead of a temp file |

## Who plays "the user"

The skills were written for one human talking to one agent. In the studio, an agent never answers its own questions, and nothing goes to the CEO directly. Every user-facing step goes through the director:

| Skill step | Who answers |
|---|---|
| `grilling` rounds, in wayfinder or alone | The director routes each question (see "Answering questions" in SKILL.md): answered from the CEO's record, by another agent in its field, or by the CEO. |
| `to-spec`: "check with the user that these seams match" | The director, after asking the owning teams whether the seams fit their code and QA whether they're testable. |
| `to-tickets`: "quiz the user" on the breakdown | The director, after asking the builders whether each ticket fits one session and whether the blocking edges are right. |
| `tdd`: confirm the seams before writing tests | The seams in the spec are already agreed. The implementer asks the director only for a seam that isn't in the spec. |
| `wayfinder`: HITL tickets (grilling, prototype, task) | Grilling: as above. Prototype: the director shows it to the CEO when it's customer-facing, otherwise asks the other product owner. Task: the agent does it if it can, otherwise the director gives the CEO a checklist. |
| `wayfinder` claims ("assign to the dev driving the map") | The director assigns tickets, so two agents never take the same one. Agents still assign themselves as the skill says, and also comment `Claimed by <name>`, since every agent shares the CEO's GitHub account. |
| `implement-spec`: merger subagent | The director merges branches that merge cleanly, and sends conflicts back to the implementer. |
| `implement-spec`: exploration subagent | Skipped. Each implementer explores its own team's view, and asks other teams on the board. |
| `implement-spec` and `implement`: final `code-review` | Per team, by a second agent from the owning team, on that team's paths only. |
| `implement-spec`: open or ready the PR | The director, which then asks the CEO to merge. |

A product owner records who decided each answer in the decision ticket's resolution comment: `Decided by: CEO`, or `Decided by: <name>, for the CEO`.

## Exploring the codebase

Several skills start by exploring the repo (`to-spec`, `to-tickets`, `tdd`, `code-review`). In the studio, an agent explores only what its team can see (its sparse view, from `studio/OWNERS.md`) plus the public docs and contracts. For anything in another team's area, it posts a `question` on the notice board for the owning team instead of reading the code.
