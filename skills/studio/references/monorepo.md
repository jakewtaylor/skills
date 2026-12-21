# The monorepo

Every studio project is one pnpm + Turborepo monorepo, so the CEO has everything in one place. Inside it, each team sees and changes only its own part, the way real teams work: to understand another team's code, you ask that team on the notice board, you don't go and read it.

Infrastructure is the exception: it lives in `cavestone-software/infra`, outside the monorepo (see [devops.md](devops.md)).

## Layout

```
apps/web/              Frontend   Next.js, React, TypeScript (strict), Tailwind
apps/api/              Backend    Laravel or Rust, wrapped in a package.json for Turborepo
packages/contracts/    Backend    The API contract: OpenAPI spec and the TypeScript client generated from it
packages/ui/           Frontend   Shared components, if the project needs them
packages/config/       Devops     Shared tsconfig, ESLint and Prettier config
e2e/                   QA         Playwright end-to-end tests against the running apps
docs/                  Product    GLOSSARY.md, ADRs (docs/adr/), agent docs (docs/agents/)
docs/teams/<team>.md   Each team  The team's public guide to its area: what it offers, how to use it
.github/, turbo.json, pnpm-workspace.yaml, package.json, pnpm-lock.yaml, .gitignore, README.md
                       Devops     Workspace tooling and CI
studio/                Director   The studio's records (see SKILL.md)
```

The studio's `studio/OWNERS.md` (from [templates/OWNERS.md](../templates/OWNERS.md)) is the source of truth for who owns what and who can see what. Change it there when the project's shape changes, such as a second app or a new package.

## Public and private

- **Public, readable by every team:** `packages/contracts/`, `docs/` (including every `docs/teams/<team>.md`), and the root tooling files.
- **Private to the owning team:** everything else. Other teams don't read it, through the filesystem, `git show`, `git log -p`, `git diff`, the main checkout or GitHub.

Each team keeps its `docs/teams/<team>.md` current: how to run its part, what it exposes, conventions others need. A good guide saves a round of questions.

## How the views are enforced

Each agent works in its own git worktree, cut down with sparse-checkout to the paths its team can see. The agent runs this first, in its worktree:

```sh
git sparse-checkout set <paths from studio/OWNERS.md for its team>
```

Cone mode always includes the files at the repo root, so `package.json`, `turbo.json` and the lockfile are there and `pnpm install` works. Sparse-checkout in a linked worktree only affects that worktree, so the main checkout stays complete. Agents must never widen their view (`git sparse-checkout add`, `disable`, `reapply` with other paths).

Devops and QA get complete checkouts, because they build and run everything. They treat other teams' source as a black box: they build it, run it and test it, but don't read it to understand it. A devops or QA agent that needs to know how something works asks the owning team, like everyone else.

Sparse-checkout keeps honest agents honest; it isn't a security boundary. The brief's rules do the rest.

## Asking another team

When an agent needs to understand something in another team's area, it posts a `question` on the notice board addressed to that team (see SKILL.md, "The notice board"). The owning team answers with an `answer` post. If the agent can't carry on without the answer, it reports back blocked, and the director wakes the owning team to answer, then resumes the asker.

A question asks for an explanation. Asking another team to change something is a `request`, which only the director can turn into work.

## Contracts between teams

- The backend owns `packages/contracts/`: the OpenAPI spec is the source of truth for the API, and the TypeScript client is generated from it with a script in that package.
- Contract first: a ticket that changes the API changes the contract in its first commit, and the backend posts a `heads-up` before the implementation lands.
- The frontend uses only the generated client. When it needs a change to the API, it posts a `request`, and the director gives the backend a task.

## Running non-JS apps in Turborepo

`apps/api` has a `package.json` whose scripts call the real tools, so `turbo run dev test build lint` covers it:

- Laravel: `"dev": "php artisan serve"`, `"test": "php artisan test"`, `"lint": "vendor/bin/pint --test"`, `"build": "composer install --no-dev --optimize-autoloader"`.
- Rust: `"dev": "cargo run"`, `"test": "cargo test"`, `"lint": "cargo clippy -- -D warnings"`, `"build": "cargo build --release"`.

Declare their outputs (`vendor/**`, `target/release/**`) in `turbo.json` so caching works.

## The lockfile

`pnpm-lock.yaml` is shared, so any team adding a dependency changes it. In a sparse worktree, `pnpm add` keeps the other packages' entries. When two branches conflict only in the lockfile, the implementer merges the integration branch into its own, runs `pnpm install` (pnpm resolves conflicts in its own lockfile) and commits the result.

## Founding the monorepo

The founding scaffold is devops's first ticket: the root tooling (`pnpm-workspace.yaml`, `turbo.json`, root `package.json` with `dev`, `test`, `lint`, `build` and `typecheck` running through Turborepo, `packages/config`), CI that runs `turbo run lint typecheck test build` on every pull request, an `.nvmrc`, and `docs/teams/devops.md`. It also creates empty owners' guides for the other teams in `docs/teams/`.

The apps themselves are scaffolded by their teams as the first tickets of the first spec, once discovery has settled the stack.
