## KVM Test framework

Libreswan's test framework can be run using KVM guests, and the `./kvm`
script. It is strongly recommended to run the test suite on a host
machine that has a CPU with virtualisation instructions.

To access files on the host file system:

- Fedora uses the PLAN9 filesystem (9p)
- Other guests (Alpine, Debian, FreeBSD, NetBSD, OpenBSD) use NFS via
  the NAT interface

For an overview of the network see [Topology](./Testing:-Topology).

## Download and configure libreswan

### Fetch Libreswan

The libreswan source tree includes all the components that are used on
the host and inside the test VMs. To get the latest source code using
git:

```
git clone https://github.com/libreswan/libreswan
cd libreswan
```

Developers can use `Makefile.inc.local` to override default build
settings. Create the file:

```
touch Makefile.inc.local
```

(packaging systems should not use this, and instead explicitly pass the
make variables to the make command)

### Create \$(KVM_POOLDIR) for storing VM disk images

The pool directory is used used to store:

- VM disk images
- install CD/DVD images
- downloaded packages installed into the VMs
- other files

and can get quite large. It can and should be shared between build trees
(this reflects libvirt which has a single name space for domains).
\$(KVM_PREFIX) (see further down) addresses the lack of name spaces.

By default \$(top_srcdir)/../pool (../pool) is used (that is, adjacent
to your source tree). It will need to be created.

Alternatively the shared pool directory can be specified explicitly by
setting the make variable KVM_POOLDIR in Makefile.inc.local vis:

```
mkdir KVM_POOLDIR=/home/libreswan/pool
echo KVM_POOLDIR=/home/libreswan/pool >> Makefile.inc.local
```

### Configure \$(KVM_LOCALDIR) to store test domain disks in /tmp/pool (tmpfs) (optional)

By default, all disk mages are stored in \$(KVM_POOLDIR) (see above).
Since the test VM disk images do not need long-term storage (i.e.,
survive a reboot), \$(KVM_LOCALDIR) can be used to specify that test VM
disk images are stored in /tmp vis:

```
echo KVM_LOCALDIR=/tmp/pool >> Makefile.inc.local
```

This has the advantage of eliminating physical disk I/O as a bottle neck
when accessing VM disk images; but the disadvantage of needing to
re-build the test disk images after a reboot.

Note: now that the domains are 100% transient this may have zero
benefit.

### Configure \$(KVM_PREFIX) to allow allow multiple build trees on a machine (optional)

By default the domains and networks are assigned names such as linux,
east, 198_18_1, et.al.. The problem is that these names are not unique
between build trees, and as a result, all build trees try to use the
same domains and networks.

The "fix" is to define \$(KVM_PREFIX) in Makefile.inc.local, giving it a
different value in each build tree. For instance:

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

### Configure \$(KVM_WORKERS) to run things in parallel (Optional)

By default all operations (building and testing) is serialized (even the
VMs are given only one CPU!). If the host has plenty of cores then the
parallelism can be increased using \$(KVM_WORKERS). It does the
following:

\- assigns \$(KVM_WORKERS) CPUs to the build VMs - runs
`make -j $(KVM_WORKERS)` when building and installing libreswan - runs
\$(KVM_WORKERS) tests in parallel

To make running tests in parallel possible \$(KVM_PREFIX) and the
numbers 1..\$(KVM_WORKERS) are combined to generate unique domain and
network names. For instance, with:

```
KVM_PREFIX=a.
KVM_WORKERS=3
```

the prefixes a., a2, a3 are used generating the names a.east, a2east,
a3east, et.al.

Note: \$(KVM_WORKERS) is ignored when \$(KVM_PREFIX) is not set. This
might be a bug.

### Generate a web page of the test results (optional)

See the [nightly test results](http://testing.libreswan.org) for an
example and how to set up a web server so results can be viewed
remotely.

To initially create the web directory `RESULTS/` and populate it with
the current test results use:

```
make web
```

Further test runs will update the `RESULTS/` directory. The files can
the be viewed using <http://file>.

To disable web page generation, delete the directory `RESULTS/`.

To instead publish the results on the web, point `$(WEB_SUMMARYDIR)` at
the web directory:

```
$ WEB_SUMMARYDIR=/var/www/html/results >> Makefile.inc.local
```

## Running the testsuite

The testsuite is driven using the top-level script `./kvm`

### For the impatient: `./kvm install check`

To build the VMs, and build and install (or update) libreswan, and then
run the tests, use:

```
./kvm install check
```

### Running the testsuite

./kvm install
update the KVMs ready for a new test run

<!-- -->

./kvm check
run the testsuite, previous results are saved in `BACKUP/-date-`

<!-- -->

./kvm recheck
run the testsuite, but skip tests that already passed

<!-- -->

./kvm results
list the results from the test run

<!-- -->

./kvm diffs
display differences between the test results and the expected results,
exit non-zero if there are any

<!-- -->

./kvm test-clean
delete the current test results

the operations can be combined on a single line:

`./kvm test-clean install check recheck diff`

and individual tests can be selected (see Running a Single Test, below):

`./kvm install check diff testing/pluto/*ikev2*`

To stop `./kvm` use control-c or `./kvm kill` from another terminal.

### Updating Certificates

The full testsuite requires a number of certificates. If not present,
then `./kvm check` will automatically generate them using the domain
`linux`. Just note that the certificates have a limited lifetime. Should
the test system detects out-of-date certificates then `./kvm check` will
barf.

To rebuild the certificates:

```
./kvm keys
```

can be used to force the generation of new certificates.

### Maintaining (rebuilding and updating) the Domains

In normal operation, the only domains of interest are:

build domains (linux, netbsd, ...)
`./kvm install` uses these for incremental builds

to force a scratch build run `./kvm uninstall`

<!-- -->

test domains (east, west, ...)
`./kvm install` always rebuilds these

since these domains are transient, they disappear after a reboot

And to clean up everything:

```
./kvm clean
```

Finally, to upgrade the domains:

```
./kvm upgrade
```

Per above, these can be combined:

```
./kvm test-clean install check
./kvm upgrade install check
```

Internally, additional domains are created.

The table below lists all the domains and how to manipulate them.
There's no need to delete a domain before rebuilding it. For instance:

```
./kvm test-clean upgrade install check
```

is equivalent to:

```
./kvm test-clean
./kvm downgrade
./kvm upgrade
./kvm transmogrify
./kvm install
./kvm check
```

There are two variants of each command. The first creates all the
domains, the second only creates the specified domain.

<table>
<tbody>
<tr class="odd">
<td><p>step</p></td>
<td><p>new domain</p></td>
<td><p>create</p></td>
<td><p>cloned from</p></td>
<td><p>mounts</p></td>
<td><p>networks</p></td>
<td><p>delete delete</p></td>
<td><p>notes</p></td>
</tr>
<tr class="even">
<td><p>base</p></td>
<td><p><code>linux</code>-base</p></td>
<td><p>./kvm base<br />
./kvm base-<code>linux</code></p></td>
<td><p>ISOs</p></td>
<td><p>/pool<br />
/bench</p></td>
<td><p>gateway</p></td>
<td><p>./kvm purge<tt>./kvm demolish</p></td>
<td><p>installs the bare minimum needed to get a domain on the
network<br />
root's account is hacked so that exit codes appear in the prompt<br />
demolish also deletes the gateway</p></td>
</tr>
<tr class="odd">
<td><p>upgrade</p></td>
<td><p><code>linux</code>-upgrade</p></td>
<td><p>./kvm upgrade<br />
./kvm upgrade-<code>linux</code></p></td>
<td><p><code>linux</code>-base</p></td>
<td><p>/pool<br />
/bench</p></td>
<td><p>gateway</p></td>
<td><p>./kvm downgrade</p></td>
<td><p>installs and/or upgrades all packages needed to build and test
libreswan using a local cache</p></td>
</tr>
<tr class="even">
<td><p>transmogrify</p></td>
<td><p><code>linux</code></p></td>
<td><p>./kvm transmogrify<br />
./kvm transmogrify-<code>linux</code></p></td>
<td><p><code>linux</code>-upgrade</p></td>
<td><p>/pool<br />
/bench<br />
/source<br />
/testing</p></td>
<td><p>gateway</p></td>
<td><p>./kvm uninstall<br />
./kvm clean</p></td>
<td><p>transmogrify the domain adding configuration and other files
needed to build and test<br />
if necessary install custom kernels and/or save kernels for direct
boot</p></td>
</tr>
<tr class="odd">
<td><p>install</p></td>
<td><p>east et.al.</p></td>
<td><p>./kvm install<br />
./kvm install-<code>linux</code></p></td>
<td><p><code>linux</code></p></td>
<td><p>/source<br />
/testing</p></td>
<td><p>test networks<br />
possibly gateway</p></td>
<td><p>./kvm uninstall<br />
./kvm clean</p></td>
<td><p>install linux and then clone creating test domains<br />
</p></td>
</tr>
</tbody>
</table>

### Mount Points

In normal operation, the only mount points of interest within a domain
are `/source` and `/testing`. These are configured to point at the
current source tree.

Internally, the following additional mount points are used:

|          |                   |                   |                |                                      |
|----------|-------------------|-------------------|----------------|--------------------------------------|
| mount    | variable          | default           | use when ...   | notes                                |
| /testing | \$(KVM_TESTDIR)   | libreswan/testing | running tests  | the tests to run                     |
| /source  | \$(KVM_SOURCEDIR) | libreswan/        | during install | the source code to build and install |
| /bench   | \$(KVM_SOURCEDIR) | libreswan/        | building VMs   | the scripts driving the tests        |
| /pool    | \$(KVM_POOLDIR)   | pool/             | building VMs   | KVMs and caches                      |

It is possible, although unusual, to point these at different source
trees. For instance: testing.libreswan uses benchdir (/bench) for the
scripts, and rutdir (/source, /testing) for the directory being tested;
when testing old code /source can be pointed at an alternative directory
that contains the sources that are to be built and tested.

## Console Access (using `./kvm sh HOST`)

See also [SSH Access](./Testing:-KVM:-SSH) for full SSH access.

The command

```
./kvm sh HOST
```

can be used to access any domains console.  HOST can be a build domain
(linux, fedora, netbsd, freebsd, openbsd, alpine, debian) or a test
domain (east, west, rise, set ...).  The command:

- boots and logs into HOST when needed

- handles $(KVM_PREFIX) (`linux` becomes an alias for
  $(KVM_PREFIX)linux)

- configures the terminal (setting width, height, et.al. so VI works)

For instance:

`$ ./testing/utils/kvmsh.py east`
`[...]`
`Escape character is ^]`
`[root@east ~]# printenv TERM`
`xterm`
`[root@east ~]# stty -a`
`...; rows 52; columns 185; ... `
`[root@east ~]#`

Limitations:

- no file transfer but files can be transfered using mount points such
  as `/pool`, `/testing`, and `/source`.

- only one terminal per VM
