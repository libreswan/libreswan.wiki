There are two ways to run an individual test:

1.  the test to run can be specified on the command line:

```
kvm check testing/pluto/basic-pluto-01
```

2.  the test is implied when running `kvm` from a test directory:

```
cd testing/pluto/basic-pluto-01
../../../kvm
../../../kvm diff
```

But there's a catch:

  _In single test mode, `./kvm` does not perform a full post-mortem on
  the run test._

When running multiple tests, `./kvm` includes the post-mortem steps:

- shutting down pluto
- checking for core files
- destroying the VM

Which can flush out some problems.  But single-test mode `./kvm` skips
this step:

- pluto is left running
- the domains are left up

Leaving things running means that, once the test has completed, it is possible to login and have a look around:

```
./kvm sh east
east# ipsec status
```

and even attach a debugger to `pluto` before it is shutdown:

```
./kvm sh east
east# gdb --pid $(pidof pluto)
(gdb) shell ipsec stop &
(gdb) continue
```

To instead force post-mortem, add:

`KVMRUNNER_FLAGS += --run-post-mortem`

to `Makefile.inc.local`.
