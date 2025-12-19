## Debugging Pluto inside the VM

First, check that `KVM_RUN_POST_MORTEM` is not set.  If it is set to
`true`, `./kvm`, at the end of a test run, will shut down pluto and
then shutdown the VMs.

In all cases, it's assumed that the test `basic-pluto-01` is is
causing problems.

### Core Dump During A Test

Run the test, then login and use GDB to examine the core dump:

```
./kvm check testing/pluto/basic-pluto-01`
./kvm sh east
east# gdb --core /tmp/core.pluto.NNN
(gdb) bt
```

### Core Dump During Shutdown

Run the test (remember, with `KVM_RUN_POST_MORTEM` unset, pluto will
not be shutdown), then login and use GDB to attach to the pluto
process, and then command Pluto to shutdown:

```
./kvm check testing/pluto/basic-pluto-01`
./kvm sh east
east# gdb /usr/local/libexec/ipsec/pluto $(pidof pluto)
(gdb) shell ipsec shutdown &   # run command in background
(gdb) continue                 # let pluto process request
... crash happens ...
(gdb) bt
```

**Note the `&`. `ipsec shutdown` will be run in the background.

### Running a test with systemd watchdog disabled

Two terminals are needed.

On east, the watchdog timer first needs to be disabled:
```
./kvm sh east
east# sed -i -e '/WatchdogSec=/ s/^/#/' /usr/lib/systemd/system/ipsec.service
```
after which the test can be started:
```
east# cd /testing/basic-pluto-01
east# ./eastinit.sh
east# gdb /usr/local/libexec/ipsec/pluto $(pidof pluto)
(gdb) continue
....
```
On west, the test is run per normal:
```
./kvm sh west
east# cd /testing/basic-pluto-01
east# ./westinit.sh
east# ./westrun.sh
```

Alternatively, systemd's watchdog can be permanently disabled in the
KVM build by adding `KVM_USE_SYSTEMD_WATCHDOG=false` to
`Makefile.inc.local`.

### Interactively Debugging A Test

This time both `east` and `west` are used.  And pluto is started
manually (not via systemd).  Two terminals are required.

In the first terminal get pluto started on `east` with `connection`
loaded. Notice how `ipsec add connection` is invoked by momentarily
halting pluto, running the command in the background, and then
continuing pluto:

```
./kvm sh east
east# /testing/guestbin/swan-prep ...
east# gdb /usr/local/libexec/ipsec/pluto --nofork --config /etc/ipsec.conf --stderrlog  --log-no-time
(gdb) run
^C
(gdb) shell ipsec add connection &
(gdb) continue
```

Next, in the second terminal, start pluto on west, load and then
initiate `connection`:

```
./kvm sh west
west# /testing/guestbin/swan-prep ...
west# gdb /usr/local/libexec/ipsec/pluto --nofork --config /etc/ipsec.conf --stderrlog  --log-no-time
(gdb) run
^C
(gdb) shell ipsec add connection &
(gdb) continue
^C
(gdb) shell ipsec up connection &
(gdb) continue
...crash...
```
