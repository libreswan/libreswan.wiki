See also [SSH Access](./Testing:-KVM:-Logging-In-Using-SSH) for full
SSH access.

The command

```
./kvm sh HOST
```

can be used to access any domains console.  HOST can be a build domain
(linux, fedora, netbsd, freebsd, openbsd, alpine, debian) or a test
domain (east, west, rise, set ...).

This command will:

- boot and log into HOST, as needed

- handle $(KVM_PREFIX) (`linux` becomes an alias for
  $(KVM_PREFIX)linux)

- configures the terminal (setting width, height, et.al. so VI works)

For instance:

```
$ ./testing/utils/kvmsh.py east
[...]
Escape character is ^]
[root@east ~]# printenv TERM
xterm
[root@east ~]# stty -a
...; rows 52; columns 185; ... 
[root@east ~]#
```

Limitations:

- no file transfer but files can be transfered using mount points such
  as `/pool`, `/testing`, and `/source`.

- only one terminal per VM
