(seeing as everyone has a "flow", why not kvm) here are some common
workflows, the following commands are used:

./kvm modified
list the test directories that have been modified

./kvm baseline
compare test results against a baseline

./kvm patch
update the expected test results

./kvm add
`git add` the modified test results

./kvm status
show the status of the currently running testsuite

./kvm kill
kill the currently running testsuite

## Running a single test

There are two ways to run an individual test:

1.  the test to run can be specified on the command line:

    kvm check testing/pluto/basic-pluto-01
2.  the test is implied when running `kvm` from a test directory:

    cd testing/pluto/basic-pluto-01

    ../../../kvm

    ../../../kvm diff

But there's a catch:

- in batch mode `pluto` is shutdown at the end of the test


this way additional post-mortem checks, such as for memory leaks and
core dumps that rely on `pluto` being stopped, can be performed

- in single test mode the system is left running


this way it is possible to log in and look around the running system and
attach a debugger to `pluto` before it is shutdown

To instead force post-mortem, add:

`KVMRUNNER_FLAGS += --run-post-mortem`

to `Makefile.inc.local`.

## Working on individual tests

The `modified` command can be used to limit the test run to just tests
with modified files (according to git):

./kvm modified install check diff
install libreswan and then run the testsuite against just the modified
tests, display differences differences

./kvm modified recheck diff
re-run the modified tests that are failing, display differences

./kvm modified patch add
update the modified tests applying the latest output and add them to git

this workflow comes into its own, when updating tests en-mass using sed,
for instance:

`sed -i -e 's/PARENT_//' testing/pluto/*/*.console.txt`
`./kvm modified check`

## Controlling a test run remotely

Start the testsuite in the background:

`./kvm nohup check`

To determine if the testsuite is still running:

`./kvm status`

and to stop the running testsuite:

`./kvm kill`

## Running a Custom Kernel

### Custom NetBSD Kernel

Build the kernel per upstream documentation and then copy it to:

`$(KVM_POOLDIR)/$(KVM_PREFIX)netbsd-kernel`

During transmogrify the stock kernel will be replaced with the above.

### Custom Linux Kernel

The linux domains (east, west, et.al.) test domains boot the kernel
directly using:

`$(KVM_POOLDIR)/$(KVM_PREFIX)linux-upgrade.vmlinuz`
`$(KVM_POOLDIR)/$(KVM_PREFIX)linux-upgrade.initramfs`

These files are re-created whenever `upgrade` is run. To boot a
different kernel, replace the above (or edit the corresponding east.xml
et.al. file with the new location).

## Building and testing an old branch

Old branches have two problems:

- the KVM codebase is out-of-date
- the OS releases are gone

Here are two ways to get around it:

### Using a test-bench

This workflow works best when working on an old branch (lets say v4.11)

Two repositories are used:

1.  repo under test aka `RUTDIR`

    this contains both the sources and the tests
2.  `testbench`

    this contains the test scripts used to drive `${RUT}`

Start by checking out the two repositories (existing repositories can
also be used, carefully):

`RUTDIR=$PWD/v4_maint ; export RUTDIR`
`git clone `[`https://github.com/libreswan/libreswan.git`](https://github.com/libreswan/libreswan.git)` -r v4_maint ${RUTDIR}`
`git clone `[`https://github.com/libreswan/libreswan.git`](https://github.com/libreswan/libreswan.git)` testbench`

Next, configure `testbench` so that it compiles, installs, and runs
tests from `${RUTDIR}` by setting the `$(KVM_RUTDIR)` make variable:

`echo KVM_RUTDIR=$(realpath $RUTDIR)           >> testbench/Makefile.inc.local`

(`$(KVM_SOURCEDIR)` and `$(KVM_TESTINGDIR)` default to `$(KVM_RUTDIR)`;
you can also set \$(KVM_SOURCEDIR)</tt> and `$(KVM_TESTINGDIR)`
explicitly).

Now, (re-)transmogrify the `testbench` so that, within the domains,
`/source` points at `${RUT}` and `/testing` points at `${RUT}/testing`:

`./testbench/kvm transmogrify`

in the command building the fedora domain look for output like:

`--filesystem=target=bench,type=mount,accessmode=squash,source=/.../testbench \`
`--filesystem=target=source,type=mount,accessmode=squash,source=${RUTDIR} \`
`--filesystem=target=testing,type=mount,accessmode=squash,source=${RUTDIR}/testing \`

Finally install and then run a test:

`./testbench/kvm install check diff $RUT/testing/pluto/basic-pluto-01`

If you prefer you can run `testbench/kvm`:

- from the `testbench` directory as `./kvm`
- from the `${RUTDIR}` directory as `../testbench/kvm`

just do not run \$RUTDIR/kvm.

### Reviving the dead OS

Again looking at v4_maint branch. Check it out:

` git checkout ... -b v4_maint`

add the following to Makefile.inc.local:

` KVM_PREFIX=v4`
` KVM_FEDORA_ISO_URL = `[`https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Server/x86_64/iso/Fedora-Server-dvd-x86_64-35-1.2.iso`](https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Server/x86_64/iso/Fedora-Server-dvd-x86_64-35-1.2.iso)

build fedora-base:

` ./kvm base-fedora`

login to the base domain:

` ./kvm sh fedora-base`

and edit the repos per:

` /etc/yum.repos.d/fedora.repo:name=Fedora $releasever - $basearch`
` /etc/yum.repos.d/fedora.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/x86_64/os`](https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/x86_64/os)
` /etc/yum.repos.d/fedora.repo:name=Fedora $releasever - $basearch - Debug`
` /etc/yum.repos.d/fedora.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/x86_64/debug/tree/`](https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/x86_64/debug/tree/)
` /etc/yum.repos.d/fedora.repo:name=Fedora $releasever - Source`
` /etc/yum.repos.d/fedora.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/source/tree/`](https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/35/Everything/source/tree/)
` /etc/yum.repos.d/fedora-updates.repo:name=Fedora $releasever - $basearch - Updates`
` /etc/yum.repos.d/fedora-updates.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/x86_64/`](https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/x86_64/)
` /etc/yum.repos.d/fedora-updates.repo:name=Fedora $releasever - $basearch - Updates - Debug`
` /etc/yum.repos.d/fedora-updates.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/x86_64/debug/`](https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/x86_64/debug/)
` /etc/yum.repos.d/fedora-updates.repo:name=Fedora $releasever - Updates Source`
` /etc/yum.repos.d/fedora-updates.repo:baseurl=`[`https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/source/tree/`](https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/35/Everything/source/tree/)

after that:

` ./kvm install check`

might work
