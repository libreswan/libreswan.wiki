Libreswan accepts patches using [Pull
Requests](https://github.com/libreswan/libreswan/pulls) on
[GitHub](https://www.github.com/libreswan/libreswan/)
(the real action happens elsewhere).

This is an overview of how we're expecting the process to work.

It's assumed you're already familiar with the basics of GIT.
_If you're just looking for a GIT crib-sheet then this is the wrong place._

- set yourself up on
  [GitHub](https://www.github.com/libreswan/libreswan/) and create a clone of
  [Libreswan](https://github.com/libreswan/libreswan/pulls) and then clone this locally.

  When setting up your local repo, its a good idea to point a remote
  at both `libreswan` and your local clone.  It makes pulling in
  upstream changes easier (and avoids a fight with GitHub).

  Branches are _your call_.  We find creating separate local build tree
  and branch for each problem is easier then a single build tree with lots of
  branches.  Either way, the the build trees all point back to your common upstream GIT repo.

- hack away

  At this point, the number of commits doesn't matter; things will be
  cleaned up later.

- commit messages look something like:
```
     ikev2: reworded ...

     Why is this being changed.

     close #BUG1 bug subject line
     see #BUG2 other bug subject line
```

The result looks like:

```
  .---MAIN-
   \
    `-CODE-TEST-TEST-CODE-... <- your local changes
```

Now editorialize your work (aka rewrite your own history):

- could commits be combined?

  For instance, forgetting to add a new test to TESTLIST should be
  combined with the commit adding the test.

- could commits be split?

  For instance, adding code to a library and testing/programs; and
  then using it.

- could commits be re-ordered?

  For instance, a series of commits that need testsuite changes should
  be interspersed with the testsuite changes.

  We're telling a story and sometimes the story reads better when
  told a different way.

- should I rebase?

  Maybe?

  + it invalidates testing done so far
  + it can easily go pear shaped - `git rebase --abort` is your friend - but
  + it's a good way to bring in mainline changes you require

- should I merge mainline into my branch?

  **NO**.

  When we go to merge the pull request into mainline, the result is a tangled mess.

  (There's probably an exception for long lived GSoC branches, which need all changes to be on a single branch, but lets ignore that for now).
  
And check it is ready:

- confirm all the commits build

  Of course, it isn't always possible, explain that in
  the Pull Request.

- test the final commit

  We're not asking that you run the full testsuite or even an individual test; however doing that will likely help everyone.

  Testing earlier commits can also help.

Creating a Pull Request:

- the subject will likely be copy/pasted into the Merge line

- be sure to address the question "how was this tested"

- GitHub probably wants a branch

Things will now look something like:

```
         .-FIX-.
        /       \
  .---MAIN-MAIN-MAIN-...
   \
    `-CODE-TEST-... <- your branch
```

Once it's reviewed and OK, it will be merged as in:

```
         .-FIX-.
        /       \
  .---MAIN-MAIN-MAIN-Merge:
   \                  /
    `-CODE-TEST------'
```

or even:

```
  .------------------Merge:
   \                  /
    `-CODE-TEST------'
```

- it isn't fast forwarded

- it isn't squashed

- the branch point, merge point, and last branch commit should all
  have good test results

  Nightly loves to find and test branch and merge points!

### Reverting

Revert (your changes) early.  Revert (your changes) often.

### Further reading:

- learn about the
  [Foxtrot](https://www.atlassian.com/blog/it-teams/stop-foxtrots-now)
  merge and other ways to tie your repo in knots

  Our repo should block them, but better to get head.
