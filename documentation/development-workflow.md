# Development Workflow

This document outlines the Git workflow and development practices for the Woodpecker CI PoC project.

## Git Workflow

We follow a simplified GitHub Flow model:

```
main (protected)
  │
  ├─── feature/issue-1-repo-initialization
  │    └─── PR #1 → merge → main
  │
  ├─── feature/issue-2-terraform-setup
  │    └─── PR #2 → merge → main
  │
  └─── fix/issue-10-database-connection
       └─── PR #10 → merge → main
```

### Branch Naming Convention

Use descriptive branch names with the following patterns:

- **Feature branches**: `feature/issue-N-short-description`
- **Bug fixes**: `fix/issue-N-short-description`
- **Documentation**: `docs/issue-N-short-description`
- **Chores/maintenance**: `chore/issue-N-short-description`

Examples:
- `feature/issue-5-github-actions`
- `fix/issue-12-rds-connection-timeout`
- `docs/issue-8-update-readme`

### Branch Protection

The `main` branch is protected:
- Direct pushes are not allowed
- Changes must come via pull requests
- Pull requests require review (when team grows)
- CI checks must pass before merging

## Development Process

### 1. Start with an Issue

Before starting work, ensure there's an issue tracking the work:

1. Check if an issue exists for your task
2. If not, create one with clear description and acceptance criteria
3. Assign the issue to yourself
4. Add relevant labels (e.g., `enhancement`, `bug`, `documentation`)

### 2. Create a Feature Branch

```bash
# Ensure you're on main and up-to-date
git checkout main
git pull origin main

# Create your feature branch
git checkout -b feature/issue-N-description
```

### 3. Make Your Changes

- Make small, logical commits
- Write clear commit messages (see Commit Message Guidelines below)
- Test your changes locally
- Update documentation as needed

```bash
# Stage specific files
git add path/to/file

# Commit with descriptive message
git commit -m "feat: add RDS module for PostgreSQL database"

# Push to remote
git push origin feature/issue-N-description
```

### 4. Keep Your Branch Updated

If `main` receives updates while you're working:

```bash
# Fetch latest changes
git fetch origin

# Rebase your branch on main
git rebase origin/main

# Force push if needed (only on feature branches!)
git push --force-with-lease origin feature/issue-N-description
```

### 5. Open a Pull Request

When your changes are ready:

1. Push your branch to GitHub
2. Open a pull request from your branch to `main`
3. Fill out the PR template:
   - Link to the related issue (e.g., "Closes #1")
   - Describe what changed and why
   - List testing performed
   - Check off acceptance criteria
4. Request review if needed
5. Ensure CI checks pass

### 6. Address Review Comments

If you receive feedback:

1. Make the requested changes
2. Commit and push to the same branch
3. Reply to comments indicating they're addressed
4. Re-request review when ready

### 7. Merge

Once approved and CI passes:

1. Use "Squash and merge" for cleaner history (if many small commits)
2. Use "Create a merge commit" for well-structured feature branches
3. Delete the feature branch after merging

## Commit Message Guidelines

Follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting, missing semicolons, etc.)
- **refactor**: Code refactoring without functionality changes
- **test**: Adding or updating tests
- **chore**: Maintenance tasks (dependencies, build scripts, etc.)
- **ci**: CI/CD pipeline changes

### Examples

```bash
# Simple feature
git commit -m "feat: add S3 backend for Terraform state"

# Bug fix with scope
git commit -m "fix(networking): correct subnet CIDR allocation"

# With body for context
git commit -m "feat: implement Fargate task definition

Add ECS task definition for Woodpecker server with:
- Container image configuration
- Environment variables
- Resource limits (CPU/memory)
- CloudWatch log group integration

Closes #7"

# Breaking change
git commit -m "feat!: migrate from RDS to Aurora

BREAKING CHANGE: Database connection string format has changed.
Update environment variables to use new Aurora cluster endpoint."
```

## Pull Request Guidelines

### PR Title

Use the same format as commit messages:

```
feat: add Woodpecker server ECS module
fix: resolve RDS security group configuration
docs: update getting started guide
```

### PR Description Template

```markdown
## Description
Brief description of changes

## Related Issue
Closes #N

## Changes Made
- Item 1
- Item 2
- Item 3

## Testing
- [ ] Tested locally
- [ ] Terraform plan runs successfully
- [ ] Terraform apply works
- [ ] Documentation updated

## Acceptance Criteria
- [ ] Criterion 1 from issue
- [ ] Criterion 2 from issue

## Screenshots (if applicable)
[Add screenshots or logs if relevant]
```

### PR Best Practices

- **Keep PRs focused**: One feature/fix per PR
- **Keep PRs small**: Aim for <500 lines of changes when possible
- **Update documentation**: Include doc updates in the same PR
- **Test thoroughly**: Validate changes before requesting review
- **Respond promptly**: Address review comments in a timely manner

## Code Review Guidelines

When reviewing PRs:

1. **Check correctness**: Does the code do what it claims?
2. **Review tests**: Are changes adequately tested?
3. **Documentation**: Is documentation updated?
4. **Style**: Does it follow project conventions?
5. **Security**: Any security implications?
6. **Performance**: Any performance concerns?

### Review Comments

- Be constructive and specific
- Explain the "why" behind suggestions
- Distinguish between blocking issues and suggestions
- Use GitHub's suggestion feature for small changes

## Terraform-Specific Guidelines

### Before Committing

```bash
# Format all Terraform files
terraform fmt -recursive

# Validate configuration
terraform validate

# Run plan to check for errors
terraform plan
```

### Sensitive Data

**Never commit**:
- AWS credentials
- Database passwords
- API keys or tokens
- `.tfstate` files
- `.terraform/` directories

Use:
- AWS Secrets Manager
- Environment variables
- `.env` files (in .gitignore)
- GitHub Secrets for CI/CD

## Continuous Integration

All pull requests trigger CI checks:

1. **Terraform Format Check**: Ensures code is formatted
2. **Terraform Validate**: Checks syntax and configuration
3. **Terraform Plan**: Generates infrastructure plan
4. **Documentation Lint**: Checks markdown formatting

PRs cannot merge until all checks pass.

## Getting Help

If you're stuck or have questions:

1. Check existing documentation
2. Review similar past PRs
3. Ask in PR comments
4. Create a discussion issue

## Quick Reference

```bash
# Start new work
git checkout main && git pull
git checkout -b feature/issue-N-description

# Make changes and commit
git add .
git commit -m "feat: description"
git push origin feature/issue-N-description

# Update with main
git fetch origin
git rebase origin/main
git push --force-with-lease

# After PR is merged
git checkout main
git pull
git branch -d feature/issue-N-description
```

## Resources

- [GitHub Flow Guide](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [Git Best Practices](https://git-scm.com/book/en/v2/Distributed-Git-Contributing-to-a-Project)
