# Owners: <studio name>

Who owns each part of the monorepo, and what each team can see. Agents set their worktree's sparse-checkout from the **Sees** column. See the studio skill's `references/monorepo.md`.

| Team | Owns (can change) | Sees (sparse-checkout paths) |
|---|---|---|
| Product | `docs/` except `docs/teams/` | `docs packages/contracts` |
| Research | `$STUDIO/research/`, `research/*` branches | `docs` |
| Backend | `apps/api/`, `packages/contracts/`, `docs/teams/backend.md` | `apps/api packages/contracts docs` |
| Frontend | `apps/web/`, `packages/ui/`, `docs/teams/frontend.md` | `apps/web packages/ui packages/contracts docs` |
| QA | `e2e/`, `docs/teams/qa.md` | Everything, as a black box: build, run and test other teams' code, never read it |
| Devops | Root tooling, `.github/`, `packages/config/`, `docs/teams/devops.md`, and pull requests on `cavestone-software/infra` | Everything, as a black box for other teams' code |
| Director | `studio/` | Everything |

Root files every team sees: `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml`, `turbo.json`, `README.md`. Only devops changes them, except that any team may add its own dependencies (which changes the lockfile).

## Changes to this file

- <date>: <what changed, e.g. "added apps/admin, owned by frontend">
