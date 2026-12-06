# GitTraining

A practice repository for the OSUBB app team's GitHub training. Nothing here is real: break it, fix it, learn.

`main` is protected the way a real project's should be: every change goes through a pull request, needs one approval from someone else, and needs the `check` job to pass.

## Exercises

Work in pairs. One types, one reads, then swap.

### 1. Clone and configure (10 min)

```
gh auth login
gh repo clone Alex-Bancila/GitTraining
cd GitTraining
git log --oneline
git status
```

### 2. Your first pull request (15 min)

Take the issue assigned to you (`gh issue list --assignee "@me"`).

```
git switch -c add/<your-username>
```

Create `team/<your-username-in-lower-case>.md` with exactly three lines (see `team/README.md`), then:

```
bash scripts/check.sh
git add team/
git commit -m "docs: add <your name> to the team (#<issue>)"
git push -u origin HEAD
gh pr create
```

The PR body must say `Closes #<issue>`.

### 3. Review your partner (10 min)

```
gh pr checkout <their PR number>
gh pr diff
```

Leave one comment on a line on github.com (Files changed), request a change, then approve once it is fixed:

```
gh pr review <n> --request-changes -b "…"
gh pr review <n> --approve
```

Once approved and green, the author merges: `gh pr merge <n> --merge --delete-branch`.

### 4. Make a conflict (10 min)

Your pair has an issue for its line in `SCHEDULE.md`. **Both of you branch from `main` before either merges**, and both change the same line differently. The first PR merges cleanly. The second one conflicts:

```
git fetch origin
git merge origin/main
# fix SCHEDULE.md, delete the <<<<<<< ======= >>>>>>> lines
git add SCHEDULE.md
git commit
git push
```

### 5. Break CI, then fix it (10 min)

On a new branch, change your team file so the check fails (remove the `Role:` line), push, open a PR, then:

```
gh pr checks --watch
gh run view --log-failed
```

Fix it on the same branch and push again until it is green. Close the PR without merging.

### 6. Undo in public (5 min)

Find your merged commit from exercise 2 and undo it through a new PR:

```
git switch main
git pull
git switch -c revert/<your-username>
git revert <commit id>
git push -u origin HEAD
gh pr create
```

Bonus: a stacked PR. Branch from your revert branch, change something else, and open the PR with `--base revert/<your-username>`. Before merging the base, retarget the child: `gh pr edit <child> --base main`.
