This page is a work-in-progress.

## NetBSD

Build the kernel per upstream documentation and then copy it to:

`$(KVM_POOLDIR)/$(KVM_PREFIX)netbsd-kernel`

During transmogrify the stock kernel will be replaced with the above.

## Linux

The linux test domains (east, west, et.al.) boot the kernel directly
using:

```
$(KVM_POOLDIR)/$(KVM_PREFIX)linux-upgrade.vmlinuz
$(KVM_POOLDIR)/$(KVM_PREFIX)linux-upgrade.initramfs
```

These files are re-created whenever `./kvm transmogrify` is run.  To
boot a different kernel, replace the above (but remember, rerunning
`./kvm transmogrify` (also `./kvm clean` and `./kvm uninstall`) will
revert things to the old kernel.

_Would a better approach be to install the custom kernel into the
`linux-upgrade` domain?_
