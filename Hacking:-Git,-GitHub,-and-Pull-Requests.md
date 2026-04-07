Libreswan accepts patches using [Pull
Requests](https://github.com/libreswan/libreswan/pulls) on
[GitHub](https://www.github.com/libreswan/libreswan/)
(the real action happens elsewhere).

This is an overview of how the whole process can work.

_If you're a GSoC candidate and are still getting familiar with the nuances of Git and GitHub, this hopefully helps._

_If you're just looking for a Git crib-sheet then this is the wrong place._

_If you're already familiar with Git then this, again, is the wrong place._

## Set Your Self Up

- if you can, install `pretty-git-prompt`

  In the example, .bashrc contains something like:

  ```
  export PS1="[\u@\h \W \$(pretty-git-prompt)]\\$ "
  ```

- create an account on [GitHub](https://www.github.com/) and,
  from there, create a clone of
  [Libreswan](https://github.com/libreswan/libreswan/)

  + if you haven't, set up an SSH key for your account

  Lets call the account `HANDLE`

- clone your repo onto your development machine

  ```
  $ git clone git@github.com/HANDLE/libreswan
  $ cd libreswan
  [libreswan main]$
  ```

  to fetch updates from this repo, use:

  ```
  [libreswan main]$ git fetch origin
  ```

- add a _remote_ pointing back at the public libreswan repo

  ```
  [libreswan main]$ git remote add libreswan git@github.com:libreswan/libreswan
  ```

  to update from this repo use:

  ```
  [libreswan main]$ git fetch libreswan
  ```

- to update your local repo and push it upstream:

  ```
  [libreswan main]$ git fetch libreswan
  [libreswan main]$ git rebase libreswan/main
  [libreswan main]$ git push
  ```

Being able to access both your personal repo, and the official repo
locally makes life easier (and avoids a fight with GitHub).

_The astute reader will note that this page is a `git pull` free
zone._

## Create Your Draft Pull Request

Branches are _your call_, but lets assume you create one.

_We find creating a separate local build tree and branch for each
problem is easier then a single build tree with lots of branches._

- look through [Programming Conventions](./Hacking:-Programming-Conventions)

- create a branch

  Lets assume you're working on bug 555, and you like booring names.
  After creating the branch it is rebased so it is up-to-date with
  mainline.

  ```
  [libreswan main]$ git checkout -b 555 main
  [libreswan 555]$ git fetch libreswan
  [libreswan 555]$ git rebase libreswan/main
  [libreswan 555]$ git push --set-upstream origin 555
  ```

- hack away

  At this point, the number of commits doesn't matter; things will be
  cleaned up later.

The result may look like:

```
.---MAIN-
 \
  `-HACK-TEST-TEST-HACK-... <- your local changes
```

If you're looking for early feedback, consider creating a Draft Pull
Request.

## Proof-read Your Changes

Your pull request should be something that you're proud of; and not a
long series of embarrassing changes.

But before you start, push your changes to your local repo.

In the following, these commands:
```
git push
git rebase -i
gitk
git reset HEAD^
```

are all your friends.  Get friendly; and if you like using something
like `code` get friendly with that.

While reviewing your changes, here are some things to consider:

- should commit messages be reworded?

  The final commits should look something like:

  ```
  ikev2: reworded ...

  Rough idea of what this does.

  close #BUG1 bug subject line
  see #BUG2 other bug subject line
  ```

- should commit messages be changed to comments?

  Often it is better put "why it was changed" with the changes.

- should commits be combined?

  For instance.  If you are asked to tweak your code, fold that into
  the original change.

  (btw, everyone forgets TESTLIST)

- should commits be split?

  For instance: we like to keep the following separate:

  + `testsuite/` changes; they swamp everything else
  + `lib/` additions with their tests in `testing/programs`
  + `programs/` changes

  Here's one method, using `git reset`.
  changes; and library + testing/programs changes separate to
  programs/pluto changes

  ```
  [libreswan 555]$ git push # make a backup
  [libreswan 555]$ git reset --soft HEAD^
  [libreswan 555]$ git status
  testing/pluto/TESTLIST
  testing/pluto/basic-pluto-01/description.txt
  programs/pluto/plutomain.c
  [libreswan 555]$ git commit programs/pluto/plutomain.c
  ...
  [libreswan 555]$ git commit testing/pluto/
  ...
  [libreswan 555]$ git status
  [libreswan 555]$ # git push --force
  ```

  _The astute reader will note that, contrary to test-first-dogma, the
  testsuite changes were put after the code changes.  We're not
  fussed._

- should commits be re-ordered?

  For instance, a series of commits that eacn need testsuite changes
  could be be interspersed with the testsuite changes.

  We're telling a story and sometimes the story reads better when
  told a different way.

  `git rebase -i` helps here

- should I rebase?

  Perhaps?  Especially when the branch is getting old, or
  there's stuff in mainline that will affect your code.

  Just remember that a rebase will invalidate testing;
  **and a rebase is not a merge**.  To get specific:

  ```
  [libreswan 555↑2]$ git fetch libreswan
  [libreswan 555↑2]$ git rebase libreswan/main
  [libreswan 555↑120]$
  ```

- should mainline be merged into the branch?

  **Please, no.**. The result is a tangled mess.

  (There's probably an exception for long lived GSoC branches, which
  need all changes to be on a single branch, but lets ignore that for
  now).

- should a value statement, framing this "Enterprise Ready" holistic
  work ensuring an end-to-end mission statement using strategic
  pillars, be included?

  Er, NO!

- confirm all the commits build

  Of course, it isn't always possible, explain that in the Pull
  Request.

- test the final commit

  We're not asking that you run the full testsuite or even an
  individual test; however doing that will likely help everyone.

  Testing earlier commits can also help.

## Create that Pull Request:

- the subject will likely be copy/pasted into the Merge line

- be sure to address the question "how was this tested"

- GitHub probably wants a branch

## I've got feedback

Here are some common cases:

- tweak the code

  make the changes to the top of your branch but then
  use `rebase -i` or some such to combine them with
  the original code

- rebase

  ```
  git fetch libreswan
  git rebase libreswan/main
  ```

  there's a chance things go north, when that happens `git rebase
  --abort` helps; and remember the original work is still upstream in
  case recovery is needed.

## What happens next

Things will now look something like:

```
         .-FIX-.
        /       \
  .---MAIN-MAIN-MAIN-...
   \
    `-CODE-TEST-... <- your branch
```

Once it's reviewed and OK, it will be merged using command line tools.
The result is:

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

## What really happens next

i.e., what the maintainers do

At the bottom of the pull-request is `Review command line
instructions`.  Those instructions say to branch mainline and then
pull the changes onto it.  That just seems to create a mess.  Below
are alternatives:

### Strategy: simple merge

- fetch (**not pull**) the changes

  ```
  $ git fetch git@github.com:USER/libreswan.git BRANCH
  From github.com:USER/libreswan
   * branch                  BRANCH -> FETCH_HEAD
  ```

- look around

  ```
  $ git log FETCH_HEAD ^main
  $ git log main ^FETCH_HEAD
  $ gitk FETCH_HEAD
  ```

- merge:

  ```
  $ git checkout main
  $ git merge --no-ff --signoff FETCH_HEAD --author 'get-it-from-the-branch'
  ```

  + `--signoff` is really important, makes clear the COMMITTER did the
  review

  + '--author' is really important, gives credit (don't worry, GIT
  preserves COMMITTER)

  + insert **Merge _meaningful title_ [by _USER_]** at top (steal text
  from pull request?)

  + add details (again steal text from pull request?)

  + list fixed bugs in full so that someone reading history isn't
  immediately forced to refer to the bug database vis:

    ```
    close #NNN description of bug
    ```

  + leave `Merge ...` at bottom?  **this seems to be critical**?!?

  + consider tweaking CHANGES (or as follow up commit)

- test

- push

### Strategy: the rebased merge

Should the pull-request be getting stale (or its GSoC season where
there's a flurry of commits), or you see that some tweaking is needed,
consider first rebasing:

- give USER a heads up

  You're about to scribble all over their pull-request branch.

- fetch (**not pull**) the branch

  ```
  $ git remote add USER git@github.com:USER/libreswan.git
  ```

- checkout the branch

  ```
  $ git checkout BRANCH
  ```

- rebase

  ```
  [BRANCH]$ git fetch libreswan
  [BRANCH]$ git rebase libreswan/main
  [BRANCH]$ git rebase libreswan/main
  [BRANCH ^10v5]$ git push --force # by default GITHUB lets us push to pull-request branches!?!
  [BRANCH]$
  ```

- test

- merge

  ```
  [BRANCH]$ git checkout main # I'm assuming this is upstream
  [main]$ git merge --no-ff --signoff --author USER BRANCH
  ```

now continue per simple merge

### Strategy: cherry-pick

Testsuite tweaks, which tend to be single trivial changes are a good
candidate (but does this confuse GitHub which leaving it convinced
that the change wasn't merged, would `merge --ff --squash` be
better?):

- fetch (**not pull**) the changes

  ```
  $ git fetch git@github.com:USER/libreswan.git BRANCH
  From github.com:USER/libreswan
   * branch                  BRANCH -> FETCH_HEAD
  ```

  ```
  $ git cherry-pick --no-ff --signoff FETCH_HEAD
  ```

  + `--signoff` is **really really** important - we need to know who
  pulled it in (yes it's in committer?).

- test

- push

## Reverting

Revert (your changes) early.  Revert (your changes) often.

## Further reading:

- learn about the
  [Foxtrot](https://www.atlassian.com/blog/it-teams/stop-foxtrots-now)
  merge and other ways to tie your repo in knots

  Our repo should block them, but better to get head.
