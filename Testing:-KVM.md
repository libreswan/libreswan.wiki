## KVM Test framework

Libreswan's test framework can be run using KVM guests, and the `./kvm`
script. It is strongly recommended to run the test suite on a host
machine that has a CPU with virtualisation instructions.

To access files on the host file system:

- Fedora and Debian uses the _Plan 9_ filesystem (9p)
  <br>virt-io is [not](https://github.com/libreswan/libreswan/issues?q=is%3Aissue%20state%3Aopen%20virtio) used
- Other guests (Alpine, FreeBSD, NetBSD, OpenBSD) use NFS via the NAT interface

For an overview of the network see [Topology](./Testing:-Topology).

## TL;DR?

You must set up your host system; then try:
```
git clone https://github.com/libreswan/libreswan
./kvm install check
```

But we recommend that you go through the numbered steps.
