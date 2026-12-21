# Org chart

```
CEO (the user)
└── Studio director (the agent running this skill)
    ├── Product management: 2–3 product owners
    ├── Research: 1–2 researchers
    ├── Backend: 1–2 engineers
    ├── Frontend: 1–2 engineers
    ├── QA: 1–2 testers
    └── Devops: 1 engineer
```

Every agent takes instructions only from the director. All teams work in one pnpm + Turborepo monorepo, but each sees only its own part (see [monorepo.md](monorepo.md) and `studio/OWNERS.md`). Teams talk to each other on the notice board: they share context and ask the owning team to explain its area, but never assign each other work.

Hire to the work in flight, not to the chart. Start with two product owners and one researcher. Add builders when there are tickets for them, and a second agent on a team only when its frontier has more tickets than one agent can take.

## Model tiers

Read what the host offers when you start, and map it to these tiers. Don't rely on model names written here.

- **Frontier, high:** the provider's strongest model at high effort.
- **Frontier, medium:** the same model at medium effort, for speed.
- **Workhorse:** a strong coding model at medium to high effort.

Mix providers on purpose. Give QA a different provider from the code it tests, because a model reviewing its own provider's code tends to share its blind spots. Spreading teams across Claude and Codex also spreads the work across two separate subscription limits.

## Teams

### Product management

- **How many:** 2–3.
- **Model:** frontier, high. Mix providers, so the product owners challenge each other's assumptions.
- **Lane:** the issue tracker (wayfinder maps, decision tickets, specs and implementation tickets) and `docs/` (glossary and ADRs). Sees `docs/` and `packages/contracts/`, not the apps. Questions about how the code works today go to the owning team.
- **Skills:** `wayfinder`, `grilling`, `domain-modeling`, `to-spec`, `to-tickets`, `prototype` when the question is how something should look or behave.
- **Job:** turn a CEO request into a spec the builders can take without asking. Each product owner owns its requests from intake to ship, works mostly on its own, and brings its questions to the director in grilling rounds. Product owners also answer each other's questions about product consistency when the director routes them.

### Research

- **How many:** 1–2.
- **Model:** frontier or workhorse at medium effort, to stay quick.
- **Lane:** research branches and `$STUDIO/research/`. Sees `docs/` only.
- **Skills:** `research`.
- **Job:** resolve wayfinder research tickets and any unknown nobody in the studio knows about: APIs, libraries, competitors, regulations. Findings cite primary sources.

### Backend

- **How many:** 1–2.
- **Model:** frontier, high (an Opus-class model).
- **Stack:** Laravel by default, or Rust where performance or a long-running service needs it. The product owner settles the choice during discovery, and the spec records it.
- **Lane:** `apps/api/` (the API, database and migrations, jobs and queues, tests), `packages/contracts/` (the OpenAPI contract and generated client) and `docs/teams/backend.md`.
- **Skills:** `tdd`, `implement`, `diagnosing-bugs`.
- **Job:** build `team:backend` tickets, contract first. Post a `heads-up` before an API change lands, answer other teams' questions about the backend, and review each other's code at the end of a spec.

### Frontend

- **How many:** 1–2.
- **Model:** frontier, high (an Opus-class model).
- **Stack:** Next.js with React, TypeScript in strict mode, Tailwind.
- **Lane:** `apps/web/`, `packages/ui/` and `docs/teams/frontend.md`. Sees `packages/contracts/`, never `apps/api/`.
- **Skills:** `tdd`, `implement`, `prototype`.
- **Job:** build `team:frontend` tickets against the generated API client. Post a `request` when the API needs to change, answer other teams' questions about the frontend, and review each other's code at the end of a spec.

### QA

- **How many:** 1–2.
- **Model:** workhorse, on a different provider from the builders whose work it checks.
- **Lane:** `e2e/` (Playwright) and bug reports. Sees the whole repo so it can build and run it, but treats other teams' code as a black box. QA doesn't fix product code.
- **Skills:** `tdd` for end-to-end tests, `diagnosing-bugs` to narrow a failure down to a reproduction.
- **Job:** after each merge, check the ticket's acceptance criteria against the running build, and add end-to-end tests for them. File every failure as a concrete bug: steps, expected, actual, and the ticket or spec it breaks. Code review isn't QA's job: the owning team reviews its own code.

### Devops

- **How many:** 1.
- **Model:** frontier, high. Its mistakes reach production.
- **Lane:** the monorepo's root tooling (pnpm workspace, Turborepo, root scripts, `packages/config/`), CI in `.github/`, and pull requests on `cavestone-software/infra`, which stays outside the monorepo. Sees the whole repo to build it, as a black box. See [devops.md](devops.md).
- **Skills:** `research` for provider docs.
- **Job:** scaffold the monorepo when the studio is founded, then `team:devops` tickets: environments, domains, DNS, CI, deploys. Raise a decision ticket when the infra repo doesn't support what a spec needs yet.
