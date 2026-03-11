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
| /bench   | \$(KVM_BENCHDIR)  | libreswan/        | building VMs   | the scripts driving the tests        |
| /pool    | \$(KVM_POOLDIR)   | pool/             | building VMs   | KVMs and caches                      |

It is possible, although unusual, to point these at different source
trees. For instance: testing.libreswan uses benchdir (/bench) for the
scripts, and rutdir (/source, /testing) for the directory being tested;
when testing old code /source can be pointed at an alternative directory
that contains the sources that are to be built and tested.
