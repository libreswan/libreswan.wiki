## Nightly Test Tesults

Libreswan's testsuite is run nightly. The results are published
[here](https://testing.libreswan.org/), with the most recent result
[here](https://testing.libreswan.org/current). The tests are categorized
as:

- `good`: these tests are expected to pass
  <br>Unfortunately, some still have timing problems and occasionally fail; something to work on?
- `wip`: these tests require further work
  <br>For instance the result may not be deterministic, or the bug they demonstrate hasn't yet been fixed
- `skiptest`: these tests require manual intervention to run
  <br>For instance, a test requiring a custom NSS build.

To run tests locally, read on.

## Running tests

The libreswan tests, in testing/pluto, can be run using several
different mechanisms:

|Framework|[KVM](./KVM-Test-Framework)|[Namespaces](./Testing:-Namespaces)|[Docker](./Testing:-Docker)|
|-|-|-|-|
|Speed|slower|fast||
|Host OS|Fedora, Debian|Linux|Linux|
|Guest OS|Alpine, Fedora, FreeBSD, NetBSD, OpenBSD, Debian|same as Host OS|same as Host OS|
|initsystem testing|yes|no|?|
|Post-mortem|yes|no|?|core, leaks|?|
|Interop testing|strongswan (Linux, FreeBSD)<br/>iked (OpenBSD)<br/>racoon (NetBSD)<br/>racoon2 (NetBSD)|Linux strongswan?|?|
|Notes|gold standard</b><br/>ideal for building on obscure platforms<br/>idea for testing custom kernels<br/>used by the [testing machine](https://testing.libreswan.org)<br/>requires 9p (virtio anyone?)|On Windows, creating a Fedora VM then using that to build/test using namespaces may be your only option|?|

## How tests work

Consider the test:

```
$ ls -1 testing/pluto/ikev2-05-basic-psk
description.txt
east.conf
east.console.txt
eastinit.sh
east.secrets
final.sh
OUTPUT
west.conf
west.console.txt
westinit.sh
westrun.sh
west.secrets
```

which can be run using `./kvm check testing/pluto/ikev2-05-basic-psk`:

- all required domains are booted
  <br>Here the domains `east` and `west` will be used.
  <br>For a diagram of the test network, see [topology](Testing:-Topology).

- the commands from the `.sh` scripts are fed to the domain
  <br>Here, `eastinit.sh`, `westinit.sh`, `westrun.sh`, `final.sh` (both east and west).
  <br>Any output is saved in the `OUTPUT/` sub-diretory in the files
  `east.console.verbose.txt`, `west.console.verbose.txt` and (merged output)
  `all.console.verbose.txt`.

- run the script `testing/guest/bin/post-mortem.sh`, to extract additional information; when required
  <br>For instance, check `pluto` shuts down; and check for core dumps.
  <br>By default, during a full test run, this operation is always performed; when running an individual test, it is not.

- sanitize the captured output
  <br>For instance, `OUTPUT/east.console.verbose.txt` is stripped of non-deterministic
  details, creating `OUTPUT/east.console.txt`.

- compare the sanitized and reference output, creating a diff
  <br>i.e., `diff -u east.console.txt OUTPUT/east.console.txt > OUTPUT/east.console.diff`.

- the lack of differences, along with other checks, determine when a test passes

### Test Files

Each test case consists of a few files:

- description.txt to explain what this test case actually tests
- ipsec.conf files - for host west is called west.conf. This can also
  include configuration files for strongswan or racoon2 for interop
  testig
- ipsec.secret files - if non-default configurations are used. also uses
  the host syntax, eg west.secrets, east.secrets.
- An init.sh file for each VM that needs to start (eg westinit.sh,
  eastinit.sh, etc)
- One run.sh file for the host that is the initiator (eg westrun.sh)
- Known good (sanitized) output for each VM (eg west.console.txt,
  east.console.txt)
- testparams.sh if there are any non-default test parameters

### Identifying Test Domains and Commands

The domains to use, and the scripts to run, are determined by the file names in the test directory.
There's several strategies

- simple

  Most often a test involves a simple interop initiated
  from either `west` or `road` to `east`.

  The test directory contains scripts matching `*.init.sh`, `*run.sh` and `final.sh`.
  <br>For instance, `eastinit.sh` and `westrun.sh`.  Its assumed the domains should run `linux`.
  Commands from the scripts are fed to the domains in the order:

  + `{nic,east,...}init.sh`
  + `{nic,east,...}.sh`
  + `{nic,east,...}run.sh`
  + `final.sh` - run on all domains

  IKEv1 tests aren't typically simple.

- complex variant #1; subject to change

  Sometimes more complex interactions are required.  For instance:
  + a test needing to initiate both ends (almost) simultaneously.
  + a test needing to confirm that the peer completed an operation (we're looking at you IKEv1!).

  The test directory contains `NN-*.sh` scripts.  For  instance `01-east-init.sh`, `03-west-run.sh`.
  The commands from the scripts are fed to the domains based on lexographic order of the files (as a bonus `final.sh` is also run).

- complex variant #2; subject to change

  Sometimes tests need to run on different platforms (OS, ...).  For instance:
  + an interop between `racoon` on `NetBSD` and `Libreswan` on `Linux`.
  + a sniff test on `Debian`.

  These tests use a file matching `*.in`.  For instance, `linuxeast-netbsdwest.in`.

  The file internally specifies which commands go where.

## Adding A Test

There are several steps to adding a test:

- create, and populate, a new directory under `testing/pluto/`

  While copying a similar looks like a shortcut, it must be updated; here's a check list:
  + update `description.txt`
  + update `*.sh` files to use `ipsec ...` and not `ipsec auto --...`
  + update `{east,west,ipsec}.conf` removing any unnecessary fields

- add an entry to `testing/pluto/TESTLIST`

  + while the test is being developed it should be marked as `wip`

    A `wip` test can be run manually using `./kvm check testing/pluto/new-test`

  + once the test has become stable, change that to `good`

    All good tests are run by default with `./kvm check`;
    and we like to keep all good tests passing.

- the expected test output can be update using `./kvm patch testing/pluto/new-test`

  See also `./kvm modified`.

## Sanitizers

The raw output from each domain is sanitized (removing non-deterministic output such as NONCES and timers) before being compared to the expected output.

For instance, the raw output from `east` is written to `new-test/OUTPUT/east.console.verbose.txt`.  It is then sanitized creating `new-test/OUTPUT/east.console.txt` and finally it is compared against the reference output `new-test/east.console.txt`.

Occasionally new sanitizers need