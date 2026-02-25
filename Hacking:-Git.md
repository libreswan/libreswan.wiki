
- learn about the [Foxtrot
  Merge](https://www.atlassian.com/blog/it-teams/stop-foxtrots-now)
  and how to avoid it

  Our repo should block them, but better to get head.

- please keep test and code changes in separate commits

  we don't care about the order

- all branch commits should build

  it makes bisect easier

- smaller commits are nice

- don't rebase **after** the final testsuite run

  it invalidates the test results

  (during development, we don't care; but if you're sharing a branch
  you might find that the other developers do care)

- don't rewrite history after the final test run

  it invalidates the test results

  (during development, we don't care; but if you're sharing a branch
  you might find that the other developers do care)

- in general merging mainline into your branch just creates confusion

  (there are probably exceptions such as when branch is long lived;
  the example being GSoC branches; but only sparingly)

- commit messages look something like:
```
     subject: summary

     Why is this being changed.

     close #BUG1 bug subject line
     see #BUG2 other bug subject line
```
  but there's really no formal style

- merges use --no-ff (unless they are trivial)

- know that testing.libreswan.org (and whoever does a merge) doesn't test branches

  it just tests branch points and merge points
