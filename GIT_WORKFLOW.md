# Git Workflow Strategy - Workshop 8 Flutter SQLite App

## Repository Overview
- **Repository:** https://github.com/gupteey1-sketch/workshop8-flutter-sqlite
- **Branch:** main
- **Access:** Public

## Git Push & Pull Strategy

### 1. **Initial Setup**
```bash
# Clone the repository
git clone https://github.com/gupteey1-sketch/workshop8-flutter-sqlite.git
cd workshop8_crud

# Verify remote
git remote -v
# Output:
# origin  https://github.com/gupteey1-sketch/workshop8-flutter-sqlite.git (fetch)
# origin  https://github.com/gupteey1-sketch/workshop8-flutter-sqlite.git (push)
```

### 2. **Before Starting Work (Pull Strategy)**
```bash
# Fetch latest changes from remote
git fetch origin

# Pull latest changes to local main
git pull origin main

# Create a feature branch for new work (optional but recommended)
git checkout -b feature/your-feature-name
```

### 3. **During Development**
```bash
# Check status
git status

# Stage changes
git add .                    # Stage all changes
git add <specific-file>      # Stage specific file

# Commit with meaningful messages
git commit -m "feat: add CRUD operations for students"
git commit -m "fix: resolve SQLite database initialization"
git commit -m "docs: update README with setup instructions"
```

### 4. **Pushing Changes (Push Strategy)**
```bash
# Push to feature branch
git push origin feature/your-feature-name

# OR push directly to main (if you're confident)
git push origin main

# Verify push
git log --oneline -5   # View last 5 commits
```

### 5. **Handling Conflicts**
```bash
# If push is rejected due to remote changes
git pull origin main          # Fetch and merge latest changes

# If conflicts occur, resolve them manually in files
# Then:
git add .
git commit -m "resolve merge conflicts"
git push origin main
```

### 6. **Workflow Summary**
```
┌─────────────┐
│  Remote     │  GitHub Repository
│  (origin)   │
└──────┬──────┘
       │ git pull (download)
       │ git push (upload)
       │
┌──────▼──────┐
│   Local     │  Your computer
│  Repository │
└─────────────┘
```

## Best Practices

| Practice | Description |
|----------|-------------|
| **Commit Early & Often** | Make small, logical commits with clear messages |
| **Pull Before Push** | Always `git pull` before pushing to avoid conflicts |
| **Use Branches** | Create feature branches for new features |
| **Write Clear Messages** | Use conventional commits: `feat:`, `fix:`, `docs:`, `refactor:` |
| **Review Changes** | Use `git diff` to review changes before committing |

## Common Commands Reference

```bash
# View commit history
git log --oneline                  # Short format
git log --graph --all --oneline    # Visual branch graph

# View changes
git diff                           # Unstaged changes
git diff --staged                  # Staged changes

# Undo changes
git restore <file>                 # Discard changes in working directory
git restore --staged <file>        # Unstage file

# Branch management
git branch                         # List branches
git checkout -b <branch-name>      # Create and switch to new branch
git switch main                    # Switch to main branch

# Clean up
git clean -fd                      # Remove untracked files and directories
```

## Repository Status
- **Latest Commit:** Resolve merge and keep local Flutter project
- **Files Tracked:** 130+ files
- **Build Artifacts:** Excluded via .gitignore

---
Last Updated: 2026-08-07
