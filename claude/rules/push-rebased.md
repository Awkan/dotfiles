# Push only a branch rebased on its target

Whenever you push a branch for me, in any repository: the first push, a review round, a fix.

- **Rebase right before the push.** `git fetch origin`, then `git rebase origin/<target branch>` (the
  MR's target, `main` by default). The branch you push has no commit of the target missing from it.
- **Check again after the rebase.** Run the repository's gate (`task check` or what its CLAUDE.md
  names) on the rebased branch before pushing. A green run before the rebase proves nothing about the
  code after it.
- **Conflicts:** resolve them so both sides keep what they meant, and tell me what each one was and how
  you settled it. When the right resolution is a call only I can make, stop and ask.
- **Rewritten history:** a rebased branch that was already pushed goes with
  `git push --force-with-lease`, never a plain `--force`. Say so when you do it.
- Never rebase a branch someone else also pushes to without asking me first.
