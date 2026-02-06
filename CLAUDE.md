# CLAUDE.md

## Constraints & Policies

**Security - MUST Follow;**

- NEVER expose any KEY to the client - server-side only
- ALWAYS use environment variables for secrets
- NEVER commit ´.env.local´ ior any file with API keys
- Validate and sanitize all user input

**Code quality:**

- Typescript strict mode
- Run ´npm run lint´ before committing
- NO ´any´ types without justification

**Dependencies:**

- Prefer Shadcn components over adding new UI libraries
- Minimize external dependencies for MVP

## Documentation

- [Project Spec](project_spec.md) - Full requirements, API spec, tech details
- [Architecture](docs/architecture.md) - System design and data flow
- [Changelog](docs/changelog.md) - Version history
- [Project Status] (docs/project_status.md) - Current progress
- Update files in the docs folder after major milestones and major additions to the project.
- use the /update-docs-and-commit´ slash command when making git commits

## Repository Etiquette

**Working with Git Worktrees:**

- ALWAYS use worktrees for feature development
- NEVER commit directly to ´main´
- Branch naming: ´feature/description´ or ´fix/description´
- Each worktree lives in its own directory alongside main repo

**Git worktree workflow for major changes:**

1. Create a new worktree: ´git worktree add ../feature-name feature/feature-name´
2. Navigate to the worktree: ´cd ../feature-name´
3. Develop and commit in the worktree directory
4. Test locally before pushing:

- ´npm run dev´ - start dev server at localhost:3000
- ´npm run lint´ - check for linting errors
- ´npm run build´ - production build to catch type errors

5. Push the branch: ´git push -u origin feature/feature-name´

6. Create a PR to merge into ´main´

7. Use the ´/update-docs-and-commit´ slash command for commits - this ensures docs are updated alongside code changes

8. After PR is merged, cleanup:

- ´cd´ back to main repo
- ´git worktree remove ../feature-name´
- ´git branch -d feature/feature-name´

**Commits:**

- Write clear commit message describing the change
- Keep commits focused on single changes

**Pull Request:**

- Create PRs for all changes to ´main´
- NEVER force push to ´main´
- Include description of what changed and why

**Before pushing:**

1. run ´npm run lint´
2. run ´npm run build´ to catch type errors
3. Test the feature manually
