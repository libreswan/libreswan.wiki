Below are the most common type of IPsec configurations people use. While
written for libreswan, the instructions will work for openswan as well
unless specifically noted.

# VPN server to VPN server configurations

[host to host VPN](./HOWTO:-Host-to-host-VPN)

[subnet to subnet VPN](./HOWTO:-Subnet-to-subnet-VPN)

[host to host VPN with PSK](./HOWTO:-Host-to-host-VPN-with-PSK)

[subnet to subnet VPN with
PSK](./HOWTO:-subnet_to_subnet_VPN_with_PSK)

[route-based VPN using VTI](./HOWTO:-route-based_VPN_using_VTI)

[EoIP shared ethernet LAN using
IPsec](./HOWTO:-EoIP_shared_ethernet_LAN_using_IPsec)

[subnet to subnet using NAT](./HOWTO:-subnet_to_subnet_using_NAT)

[SElinux and Labeled IPsec
VPN](./HOWTO:-SElinux_and_Labeled_IPsec_VPN)

# VPN server for VPN client configurations

[VPN server for remote clients using
IKEv2](./HOWTO:-VPN_server_for_remote_clients_using_IKEv2)

[VPN server for remote clients using IKEv2 split
VPN](./HOWTO:-VPN_server_for_remote_clients_using_IKEv2_split_VPN)

[VPN server for remote clients using IKEv1 XAUTH with
Certificates](./HOWTO:-VPN_server_for_remote_clients_using_IKEv1_XAUTH_with_Certificates)

[VPN server for remote clients using IKEv1 XAUTH with
PSK](./HOWTO:-VPN_server_for_remote_clients_using_IKEv1_XAUTH_with_PSK)

[VPN server for remote clients using IKEv1 with
L2TP](./HOWTO:-VPN_server_for_remote_clients_using_IKEv1_with_L2TP)

[libreswan as client to a Cisco (ASA or VPN3000)
server](./HOWTO:-libreswan_as_client_to_a_Cisco_(ASA_or_VPN3000)_server)

[IKEv1 XAUTH with Google-Authenticator One Time Passwords
(OTP)](./HOWTO:-IKEv1_XAUTH_with_Google-Authenticator_One_Time_Passwords_(OTP))

[IKEv1 XAUTH with FreeOTP and
FreeIPA](./HOWTO:-IKEv1_XAUTH_with_FreeOTP_and_FreeIPA)

[subnet extrusion](./HOWTO:-subnet_extrusion)

# VPN configurations to connect to cloud providers

[Opportunistic IPsec mesh for Amazon EC2 instances on
AWS](https://aws.amazon.com/quickstart/architecture/libreswan-ipsec-mesh/)

[Creating a Secure Connection Between Oracle Cloud Infrastructure and
Other Cloud Providers with
Libreswan](https://docs.cloud.oracle.com/iaas/Content/Network/Concepts/libreswan.htm)

[Using libreswan in OpenStack as
VPNaaS](https://wiki.openstack.org/wiki/Neutron/VPNaaS/HowToInstall)

[High Availability / Failover VPN in AWS using
libreswan](High_Availability_/_Failover_VPN_in_AWS_using_libreswan)

[Microsoft Azure
configuration](Microsoft_Azure_configuration)

[OpenShift Cloud Encryption with
libreswan](https://docs.openshift.com/container-platform/3.3/admin_guide/ipsec.html)

# Libreswan's Test Cases

Libreswan's
[testsuite](https://github.com/libreswan/libreswan/tree/main/testing/pluto/TESTLIST)
is also a good source of examples. Especially when looking for something
demonstrating a more esoteric feature or option.

In addition, the [test results](https://testing.libreswan.org/) are
published [nightly](https://testing.libreswan.org/current) (see also
[Test Suite](Test_Suite)).

# Misc items

[Using Apache to serve PKCS#12 format .p12
files](Using_Apache_to_serve_PKCS#12_format_.p12_files)

[RFC 8229 - TCP support for IKEv2 and
ESP](RFC_8229_-_TCP_support_for_IKEv2_and_ESP)