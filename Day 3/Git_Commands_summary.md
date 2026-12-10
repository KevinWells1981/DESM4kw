# Git Commands Summary

## Repository Setup

| Command | Description |
|----------|-------------|
| `git clone <repository-url>` | Creates a local copy of a remote repository |
| `git init` | Creates a new Git repository in the current folder |
| `git remote -v` | Shows configured remote repositories |

**Example:**

```bash
git clone git@github.com:KevinWells1981/DESM4kw.git
```

---

## Checking Status

| Command | Description |
|----------|-------------|
| `git status` | Shows the current status of files in the repository |
| `git log` | Displays commit history |
| `git log --oneline` | Displays a simplified commit history |

**Example:**

```bash
git status
```

---

## Staging Changes

| Command | Description |
|----------|-------------|
| `git add .` | Stage all changed files |
| `git add <filename>` | Stage a specific file |

**Example:**

```bash
git add .
```

---

## Committing Changes

| Command | Description |
|----------|-------------|
| `git commit -m "message"` | Creates a commit with a message |
| `git commit --amend` | Modifies the most recent commit |

**Example:**

```bash
git commit -m "Added Day 3 database diagram"
```

---

## Pushing Changes

| Command | Description |
|----------|-------------|
| `git push origin main` | Pushes commits to GitHub |
| `git push` | Pushes commits to the tracked branch |

**Example:**

```bash
git push origin main
```

---

## Pulling Updates

| Command | Description |
|----------|-------------|
| `git pull` | Downloads and merges remote changes |
| `git fetch` | Downloads remote changes without merging |

**Example:**

```bash
git pull
```

---

## Branch Management

| Command | Description |
|----------|-------------|
| `git branch` | Lists branches |
| `git branch <branch-name>` | Creates a new branch |
| `git checkout <branch-name>` | Switches branch |
| `git checkout -b <branch-name>` | Creates and switches to a new branch |
| `git merge <branch-name>` | Merges a branch into the current branch |

**Example:**

```bash
git checkout -b feature/customer-table
```

---

## Undoing Changes

| Command | Description |
|----------|-------------|
| `git restore <file>` | Discards changes to a file |
| `git reset --hard HEAD` | Discards all local changes |
| `git revert <commit-id>` | Reverses a commit |

**Example:**

```bash
git restore diagram.sql
```

---

## Configuration

| Command | Description |
|----------|-------------|
| `git config --global user.name "Name"` | Sets username |
| `git config --global user.email "email@example.com"` | Sets email |
| `git config --global --list` | Displays current settings |

**Example:**

```bash
git config --global user.name "Kevin Wells"
git config --global user.email "kevinwells81@yahoo.co.uk"
```

---

## Typical Git Workflow

```bash
git pull
git status
git add .
git commit -m "Describe changes made"
git push origin main
```

## Why Git is Useful

- Tracks changes to files over time.
- Allows multiple developers to work on the same project.
- Provides version control and rollback capabilities.
- Supports collaborative development through branches and pull requests.
- Integrates with platforms such as GitHub, Azure DevOps and GitLab.

## Common Git Commands Reference

```bash
git clone <url>                # Clone repositorygit status                     # Check repository status
git add .                      # Stage all changes
git add <file>                 # Stage specific file
git commit -m "message"        # Commit changes
git push origin main           # Push changes to GitHub
git pull                       # Download and merge changes
git fetch                      # Download changes only
git branch                     # View branchesgit checkout <branch>          # Switch branchgit checkout -b <branch>       # Create and switch branch
git merge <branch>             # Merge branch
git log                        # View commit history
git log --oneline              # Simplified commit history
git restore <file>             # Undo file changes
git revert <commit-id>         # Reverse a commit
git config --global --list     # View Git configuration
```