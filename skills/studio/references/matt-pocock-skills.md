# Matt Pocock's skills in the studio

The studio's process is built on [mattpocock/skills](https://github.com/mattpocock/skills). This file says which skill each phase uses, how agents run the ones marked user-only, and who stands in for "the user" when a skill asks them something.

## Install

Every provider the studio uses needs the skills in its own harness.

```sh
# Claude Code
claude plugin install mattpocock-skills@claude-plugins-official

# Codex
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock

# Gemini CLI
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
```

Then run `setup-matt-pocock-skills` once per project repo. The director does this when it founds the studio.

## User-only skills

Several of the skills (`wayfinder`, `to-spec`, `to-tickets`, `implement-spec`, `implement`, `setup-matt-pocock-skills`, `grill-me`, `grill-with-docs`) set `disable-model-invocation`, so an agent's Skill tool refuses them. An agent told to use one of them follows its SKILL.md directly:

1. Try the Skill tool. If it refuses, find the file:

   ```sh
   find ~/.claude/plugins ~/.codex ~/.agents ~/.gemini -path '*/<skill>/SKILL.md' 2>/dev/null | head -1
   ```

2. Read it, and the files it links to, and follow it as written.

The skills these call (`grilling`, `domain-modeling`, `research`, `tdd`, `code-review`, `prototype`) can be invoked normally.

Put this instruction in every brief that names a user-only skill.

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
| Verify | QA | `code-review`, `diagnosing-bugs` |
| Bug | Builder that owns the code | `diagnosing-bugs` |
| Handover | Any agent being retired | `handoff`, written into the agent's log instead of a temp file |

## Who plays "the user"

The skills were written for one human talking to one agent. In the studio, an agent never answers its own questions, and nothing goes to the CEO directly. Every user-facing step goes through the director:

| Skill step | Who answers |
|---|---|
| `grilling` rounds, in wayfinder or alone | The director routes each question (see "Answering questions" in SKILL.md): answered from the CEO's record, by another agent in its field, or by the CEO. |
| `to-spec`: "check with the user that these seams match" | The director, after asking QA whether the seams are testable. |
| `to-tickets`: "quiz the user" on the breakdown | The director, after asking the builders whether each ticket fits one session and whether the blocking edges are right. |
| `tdd`: confirm the seams before writing tests | The seams in the spec are already agreed. The implementer asks the director only for a seam that isn't in the spec. |
| `wayfinder`: HITL tickets (grilling, prototype, task) | Grilling: as above. Prototype: the director shows it to the CEO when it's customer-facing, otherwise asks the other product owner. Task: the agent does it if it can, otherwise the director gives the CEO a checklist. |
| `wayfinder` claims ("assign to the dev driving the map") | The director assigns tickets, so two agents never take the same one. Agents still assign themselves as the skill says, and also comment `Claimed by <name>`, since every agent shares the CEO's GitHub account. |
| `implement-spec`: merger subagent | The director merges branches that merge cleanly, and sends conflicts back to the implementer. |
| `implement-spec`: open or ready the PR | The director, which then asks the CEO to merge. |

A product owner records who decided each answer in the decision ticket's resolution comment: `Decided by: CEO`, or `Decided by: <name>, for the CEO`.
