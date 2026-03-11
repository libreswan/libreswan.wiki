### Maintaining (rebuilding and updating) the Domains

In normal operation, the only domains of interest are:

build domains (linux, netbsd, ...)
`./kvm install` uses these for incremental builds

to force a scratch build run `./kvm uninstall`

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

## Internally, additional domains are created.

The KVM domains a built up using several steps.  At each step a clone is created.
This is so that updating one step (e.g., adding a package dependency) doesn't require a full rebuild of the domain from the ISO.

### Base Domain (linux-base et.al.)

The base domain is is a minimal install from the ISO.
It has the following tweaked:

- password set to "swan" or just blank
- prompt modified so that exit status appears
- mount points for `/pool` and `/bench` added
- dhcp configured

**It is not upgraded.**

### Upgrade domain (linux-upgrade et.al.)

The base domain is cloned, creating the upgrade domain, all of libreswan's package dependencies (and then some) are installed:

- the packaging system is tweaked so that /pool/??? contains a cache of downloaded packages
- packages required by libreswan are installed/upgraded
- where applicable, packages are disabled (e.g., systemd and network manager)

### Build domain (linux, et.al.)

The upgrade domain is cloned creating the build domain.
The configuration is modified to work as either a build domain or a test domain:

- scripts to detect the network interface and set the hostname are added
- mounts for /source and /testing are added
- where needed system config files are changed

this is referred to as transmogrifying.

## Maintenance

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
<tr>
<th>common name</th>
<th>domain name</th>
<th>create<br/>destroy</th>
<th>mounts</th>
<th>networks</th>
</tr>
<tr>
<td></td>
<td>ISO</td>
<td></td>
<td></td>
<td></td>
</tr>
<tr>
<td>base domain</td>
<td>linux-base<br>alpine-base<br>...</td>
<td>./kvm base [linux]<br/><br/>./kvm destroy [linux]</td>
<td>/pool<br/>/bench</td>
<td>gateway</td>
</tr>
<tr>
<td>upgrade domain</td>
<td>linux-upgrade<br/>alpine-upgrade<br/>...</td>
<td>./kvm upgrade [linux]<br/><br/>./kvm downgrade [linux]</td>
<td>/pool<br/>/bench</td>
<td>gateway</td>
</tr>
<tr>
<td>build domain</td>
<td>linux<br/>alpine<br/>...</td>
<td>./kvm transmogrify [linux]<br/>./kvm install [linux]<br/><br/>./kvm uninstall [linux]<br>./kvm clean</td>
<td>/pool<br/>/bench<br/>/source<br/>/testing</td>
<td>gateway</td>
</tr>
<tr>
<td>test domain</td>
<td>east<br/>west<br/>...</td>
<td>./kvm install</td>
<td>/source<br/>/testing<br/>/pool</td>
<td><p>test networks<br/>gateway?</td>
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
| /bench   | \$(KVM_BENCHDIR)  | libreswan/        | building VMs   | the scripts driving the tests        |
| /pool    | \$(KVM_POOLDIR)   | pool/             | building VMs   | KVMs and caches                      |

It is possible, although unusual, to point these at different source
trees. For instance: testing.libreswan uses benchdir (/bench) for the
scripts, and rutdir (/source, /testing) for the directory being tested;
when testing old code /source can be pointed at an alternative directory
that contains the sources that are to be built and tested.
