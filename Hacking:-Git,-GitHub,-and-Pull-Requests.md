Libreswan accepts patches using [Pull
Requests](https://github.com/libreswan/libreswan/pulls) on
[GitHub](https://www.github.com/libreswan/libreswan/) (but we don't
use GitHub to perform the merge).

Below are some hints on how to manage the commits.

- please keep testsuite and code changes in separate commits

  we don't care about the order (one reason is that changes to the
  testsuite can overwelm the code changes)

- smaller commits are nice

- all branch commits should build

  it makes bisect easier

- the final commit should be tested

  The merge, using --no-ff, will create:

  + a branch point
  + final commit
  + a merge point

  All three should have consistent test results (and
  testing.libreswan.org targets these).

  During development, we suggest at least running the tests being
  worked on (so that there's something to bisect).

- don't rebase **after** the final test run

  it invalidates the test results

  During development, use your judgment.

- don't rewrite history after the final test run

  it invalidates the test results

  During development, use your judgment.

- learn about the
  [Foxtrot](https://www.atlassian.com/blog/it-teams/stop-foxtrots-now)
  merge and other ways to tie your repo in knots

  Our repo should block them, but better to get head.

  Speaking of which ...

- don't merge mainline into your branch

  it just creates confusion

  (there are probably exceptions such as when a branch is very long
  lived; the example being GSoC branches; but only sparingly)

- commit messages look something like:
```
     area: summary

     Why is this being changed.

     close #BUG1 bug subject line
     see #BUG2 other bug subject line
```
