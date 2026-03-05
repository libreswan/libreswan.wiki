The KVM test framework, with a bit of tweaking, supports having
multiple source trees, each running tests independently.

## TL;DR?

try running:
```
./kvm install check
```
and fix the messages

## Makefile.inc.local

The file `Makefile.inc.local`, in Libreswan's source tree, can be used
to configure how KVM is used to run tests.

If you haven't already, create a local clone of libreswan:

```
git clone https://github.com/libreswan/libreswan
cd libreswan
```

and create an empty `Makefile.inc.local`:

```
touch Makefile.inc.local
```

(packaging systems should not use this, and instead explicitly pass
the make variables to the make command)

## Create \$(KVM_POOLDIR) for storing VM disk images

The pool directory is used used to store:

- common objects such as

  + install CD/DVD images
  + downloaded packages for installation into the VMs

  that can be shared between test setups

- per test VM specific objects such as:

  + VM disk images
  + scratch files

It can get quite large.  It can and should be shared between build
trees (this reflects libvirt which has a single name space for
domains).  \$(KVM_PREFIX) (see further down) addresses the lack of
name spaces.

By default \$(top_srcdir)/../pool (../pool) is used (that is, adjacent
to your source tree). It will need to be created.

Alternatively the shared pool directory can be specified explicitly by
setting the make variable KVM_POOLDIR in Makefile.inc.local vis:

```
mkdir KVM_POOLDIR=/home/libreswan/pool
echo KVM_POOLDIR=/home/libreswan/pool >> Makefile.inc.local
```

## Configure \$(KVM_LOCALDIR) to store test domain disks in /tmp/pool (tmpfs) (optional)

By default, disk mages are stored in \$(KVM_POOLDIR) (see above).
Since the test VM disk images do not need long-term storage (i.e.,
survive a reboot), \$(KVM_LOCALDIR) can be used to specify that test
VM disk images are stored in /tmp vis:

```
echo KVM_LOCALDIR=/tmp/pool >> Makefile.inc.local
```

This has the advantage of eliminating physical disk I/O as a bottle
neck when accessing VM disk images; but the disadvantage of needing to
re-build the test disk images after a reboot.

## Configure \$(KVM_PREFIX) to allow allow multiple build trees on a machine (optional)

By default the domains and networks are assigned names such as linux,
east, 198_18_1, et.al..  The problem is that these names are not
unique between build trees, and as a result, all build trees try to
use the same domains and networks.

The "fix" is to define \$(KVM_PREFIX) in Makefile.inc.local, giving it
a different value in each build tree. For instance:

```
$ cat libreswan-a/Makefile.inc.local
KVM_PREFIX=a.
$ cat libreswan-b/Makefile.inc.local
KVM_PREFIX=b.
```

will use names such as a.linux et.al. in the first tree and b.linux
et.al. in the second tree.

For convenience, commands such as:

```
libreswan-a$ ./kvm sh linux
```

will log into the current build tree's domain (here a.linux).

Note: due to limitations in the network stack (interfaces have a limit
of 16 characters) (the prefix needs to be short).

## Configure \$(KVM_WORKERS) to run things in parallel (Optional)

By default all operations (building and testing) is serialized (even
the VMs are given only one CPU!). If the host has plenty of cores then
the parallelism can be increased using \$(KVM_WORKERS). It does the
following:

\- assigns \$(KVM_WORKERS) CPUs to the build VMs - runs
`make -j $(KVM_WORKERS)` when building and installing libreswan - runs
\$(KVM_WORKERS) tests in parallel

To make running tests in parallel possible \$(KVM_PREFIX) and the
numbers 1..\$(KVM_WORKERS) are combined to generate unique domain and
network names.  For instance, with:

```
KVM_PREFIX=a.
KVM_WORKERS=3
```

the prefixes a., a2, a3 are used generating the names a.east, a2east,
a3east, et.al.

Note: \$(KVM_WORKERS) is ignored when \$(KVM_PREFIX) is not set. This
might be a bug.
