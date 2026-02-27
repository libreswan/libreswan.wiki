Libreswan accepts patches using [Pull
Requests](https://github.com/libreswan/libreswan/pulls) on
[GitHub](https://www.github.com/libreswan/libreswan/) (however, we don't
use GitHub to perform the merge).

Below are some hints on how to manage the commits.

- run gitk and have a look at the history

  Notice all the little branches containing a code change and a test-suite update?
  That's the norm.

- please keep test-suite and code changes in separate commits

  We don't care about the order.

  One reason for the separation is that
  test-suite changes can overwhelm change to the code.

  Functional changes tend to need a test case, non-functional
  changes do not.

- smaller commits are nice

- we suggest keeping the branch building during development

  If nothing else, for your on sanity, as it will make bisecting easier.

- we suggest testing the branch during development

  Specifically, the tests affected by the changes.

  If nothing else, for your own sanity, as it will make bisecting easier.

- smaller commits are your friend

- the final commit should be put through the test-suite

  The merge (assuming --no-ff) will result in:

  + a branch point
  + final commit
  + a merge point

  All three should have consistent test results (and
  testing.libreswan.org targets these).

- you can rebase your branch during development

  Just remember that, for shared branches, that's shared decision.

- you can rewrite history during development

  Just remember that, for shared branches, that's shared decision.

- learn about the
  [Foxtrot](https://www.atlassian.com/blog/it-teams/stop-foxtrots-now)
  merge and other ways to tie your repo in knots

  Our repo should block them, but better to get head.

  Speaking of which ...

- don't merge mainline into your branch

  it just creates confusion

  There are probably exceptions, such as when a branch is very long
  lived; but that's not the rule.

- smaller commits are, sometimes, just not possible

  Sigh.

- commit messages look something like:
```
     ikev2: reworded ...

     Why is this being changed.

     close #BUG1 bug subject line
     see #BUG2 other bug subject line
```
