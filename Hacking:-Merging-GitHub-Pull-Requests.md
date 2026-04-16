At the bottom of the pull-request is `Review command line
instructions`.  Those instructions say to branch mainline and then
pull the changes onto it.  That just seems to create a mess.  Below
are alternatives.

## The Setup

The notes below were made with a fresh repo set up as described below.
With so many pull-requests to deal with, occasionally starting with a
clean slate helps.

If you haven't already, I strongly recommend installing and using
`pretty-git-prompt` (this seems to be missing on Debian?).

```
sudo dnf install pretty-git-prompt
```
```
$ grep PS1 ~/.bashrc
export PS1="[\u@\h \W \$(pretty-git-prompt)]\\$ "
```

Now set up an empty repo and import libreswan:

```
mkdir git-hub
cd git-hub
git init
git remote add libreswan ...
git fetch libreswan
git checkout main
```

## Getting the `${HANDLE}` and `${BRANCH}`

At the bottom of the pull request `View command line instructions`.
From there get the GitHub `HANDLE` and `BRANCH` (it's assumed
`HANDLE`'s repo is called `libreswan.git`.  They will be used below
(I'd not bother setting these up as variables, they are too short
lived).

## Checkout the branch

```
[main]$ git remote add ${HANDLE} git@github.com:${HANDLE}/libreswan.git
[main]$ git fetch ${HANDLE}
[main]$ git checkout ${BRANCH}
[${BRANCH}]$ git status
```

At this point, it's probably a good idea to run tests.

## Merge the branch

There are several steps, first a very simple merge, and then a cleanup
of the commit message:

### The Merge

Create a simple merge, clean it up, and then push.

```
[${BRANCH}]$ git checkout main
[main]$ git merge --no-ff ${BRANCH}
[main ^NNN]$
```

- `--no-ff` to stop it being squashed

### The Cleanup

```
[main ^NNN]$ git commit --signoff --amend --author 'get it from a branch commit'
```

- `--signoff` you're the one approving it

- `--author`, this gives the contributor credit; don't worry, GIT
  preserves you as the COMMITTER

- at the top, add a meaningful subject line

  ```
  Merge _meaningful title_
  ```

  The pull-request's subject line is a good source.

- below the subject line, add a meaningful description

  remember to fix up listed bugs, appending the bug's subject line

- list (update) fixed bugs

  Fixed bugs need to include the subject so that the commit is
  self-contained:

  ```
  close #NNN description of bug
  ```

- leave `Merge ...` at bottom;  **this seems to be critical**?!?

- consider tweaking CHANGES (or as follow up commit)

Re-test?

### The Push

```
[main ^NNN]$ git push
```

_How to recover from a push conflict?_

## Alternatives

### The Fetch+Merge

For when the pull-request is forked from recent sources, and there's a
high confidence that it will merge cleanly, the branch can be skipped:

```
[main]$ git fetch git@github.com:${HANDLE}/libreswan.git ${BRANCH}
From github.com:${HANDLE}/libreswan
 * branch                  ${BRANCH} -> FETCH_HEAD
[main]$ git merge --no-ff FETCH_HEAD
[main ^NNN]$
```

**Now cleanup the commit per above**

### The rebase merge.

Who knew.  GitHub lets us push to pull-request branches!

If the pull-request be getting stale, or you see that some tweaking is
needed, consider first rebasing:

- set up the branch per above

- give ${HANDLE} a heads up

  You're about to scribble all over their pull-request branch.

- rebase

  ```
  [${BRANCH}]$ git fetch libreswan        # i.e., true upstream
  [${BRANCH}]$ git rebase libreswan/main  # i.e., put ${BRANCH} on top
  [${BRANCH} ^NNvMM]$ git push --force    # yes, we can do this!
  [${BRANCH}]$
  ```

now continue for a simple merge

### Strategy: cherry-pick

**GitHub refuses to believe this is a merge.**

Testsuite tweaks, which tend to be single trivial changes are a good
candidate (but does this confuse GitHub which leaving it convinced
that the change wasn't merged, would `merge --ff --squash` be
better?):

- fetch (**not pull**) the changes

  ```
  $ git fetch git@github.com:${HANDLE}/libreswan.git ${BRANCH}
  From github.com:${HANDLE}/libreswan
   * branch                  ${BRANCH} -> FETCH_HEAD
  ```

  ```
  $ git cherry-pick --no-ff --signoff FETCH_HEAD
  ```

  + `--signoff` is **really really** important - we need to know who
  pulled it in (yes it's in committer?).
