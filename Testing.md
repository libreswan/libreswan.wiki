## Nightly Test Tesults

Libreswan's testsuite is run nightly. The results are published
[here](https://testing.libreswan.org/), with the most recent result
[here](https://testing.libreswan.org/current). The tests are categorized
as:

- good: these tests are expected to pass (unfortunately, some still have
  timing problems and occasionally fail)
- wip: these tests require further work, for instance the result may not
  be deterministic, or the bug they demonstrate hasn't yet been fixed
- skiptest: these tests require manual intervention to run

To run tests locally, read on.

## Running tests

The libreswan tests, in testing/pluto, can be run using several
different mechanisms:

|Framework|[KVM](./Testing:-KVM)|[Namespaces](./Testing:-Namespaces)|[Docker](./Testing:-Docker)|
|-|-|-|-|
|Speed|slower|fast||
|Host OS|Fedora, Debian|Linux|Linux|
|Guest OS|Alpine, Fedora, FreeBSD, NetBSD, OpenBSD, Debian|same as Host OS|same as Host OS|
|initsystem testing|yes|no|?|
|Post-mortem|yes|no|?|core, leaks|?|
|Interop testing|strongswan (Linux, FreeBSD)<br/>iked (OpenBSD)<br/>racoon (NetBSD)<br/>racoon2 (NetBSD)|Linux strongswan?|?|
|Notes|gold standard</b><br/>ideal for building on obscure platforms<br/>idea for testing custom kernels<br/>used by the [testing machine](https://testing.libreswan.org)<br/>requires 9p (virtio anyone?)||?|

## How tests work

All the test cases involving VMs are located in the Libreswan directory
under `testing/pluto/`, and the lists of tests to run is in `testing/pluto/TESTLIST`.

The most basic test case is called
basic-pluto-01. Each test case consists of a few files:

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

Once the test run has completed, you will see an OUTPUT/ directory in
the test case directory:

    $ ls OUTPUT/
    east.console.diff  east.console.verbose.txt  RESULT       west.console.txt          west.pluto.log
    east.console.txt   east.pluto.log            swan12.pcap  west.console.diff  west.console.verbose.txt

- RESULT is a text file (whose format is sure to change in the next few
  months) stating whether the test succeeded or failed.
- The diff files show the differences between this testrun and the last
  known good output.
- Each VM's serial (sanitized) console log (eg west.console.txt)
- Each VM's unsanitized verbose console output (eg
  west.console.verbose.txt)
- A network capture from the bridge device (eg swan12.pcap)
- Each VM's pluto log, created with plutodebug=all (eg west.pluto.log)
- Any core dumps generated if a pluto daemon crashed

testing/baseconfigs/
configuration files installed on guest machines

testing/guestbin/
shell scripts used by tests, and run on the guest

testing/linux-system-roles.vpn/
???

testing/packaging/
???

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