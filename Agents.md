# Agents & Git Workflow

## Planning & Communication
- Always showcase and align on the full scope, architecture, UI/UX flows, data models, and edge cases before creating a branch or writing code.
- Always explicitly inform the user if a change, fix, or workaround only applies to dev/debug mode or may behave differently in production/release builds (e.g., minification, env flags, signing, or release-only lifecycle behavior).
- After every commit, summarize what was changed and verified.
- Before generating a PR reminder, ask if the user is ready for a PR or has more changes first.
- Format PR descriptions inside a fenced `markdown` code block for one-click copying.

## Git & Branching Rules
- `main` is the only permanent branch (no `develop` branch, no direct commits to `main`).
- Branch prefixes: `feat/<name>`, `fix/<name>`, `chore/<name>`, `hotfix/vX.Y.Z` (hotfixes branch off the live release tag, not `main`).
- Never run `git merge`, `gh pr create`, or `gh pr merge` — the user handles all PRs and Squash & Merges on GitHub Web.
- Keep lockfiles committed; never mix dependency or build-tool upgrades with feature work on the same branch.
- Remind the user to merge any unmerged feature branch before starting a new task.

## Task Workflow
1. **Start:** `git checkout main`, `git pull origin main`, `git checkout -b <type>/<name>`.
2. **Verify:** Run project checks (`typecheck`, `build`, `lint`, `test`) as standalone single commands until zero errors.
3. **Update & Push:** Mark the task `[x]` in `## Tasks` (if tracked), commit (`<type>: <short summary>`), and `git push -u origin <branch-name>`.
4. **PR Handoff (Mandatory Stop):** Ask if the user is ready for a PR. If yes, provide Branch, PR Title, a fenced `markdown` PR Description, and Squash & Merge instructions — then stop until the user confirms it is merged.
5. **Post-Merge Cleanup:** `git checkout main`, `git pull origin main`, `git branch -D <old-branch-name>` (`-D` is needed after Squash & Merge). Never reuse a merged branch.

## Releases & Hotfixes
- **Release:** Branch `chore/release-vX.Y.Z` from `main` → bump version & `CHANGELOG.md` → merge via PR → pull `main` → tag `git tag -a vX.Y.Z -m "Release vX.Y.Z"` and `git push origin main --tags`.
- **Hotfix:** Branch `hotfix/vX.Y.(Z+1)` from tag `vX.Y.Z` → fix, bump patch, verify, tag & push → cherry-pick into `fix/port-hotfix-vX.Y.(Z+1)` off `main` (ensuring `main`'s version/build stays strictly higher), push, and merge via PR.

## Terminal Rules (Windows)
- Run verification commands as standalone single commands (avoid `&&` or `;` chaining in PowerShell 5).
- Run commands that require network access (e.g., `npm install`) or hang in the sandbox as standalone commands with `BypassSandbox: true`.

## Tasks
