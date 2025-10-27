Below are the most common type of IPsec configurations people use. While
written for libreswan, the instructions will work for openswan as well
unless specifically noted.

# VPN server to VPN server configurations

[host to host VPN](host_to_host_VPN "wikilink")

[subnet to subnet VPN](subnet_to_subnet_VPN "wikilink")

[host to host VPN with PSK](host_to_host_VPN_with_PSK "wikilink")

[subnet to subnet VPN with
PSK](subnet_to_subnet_VPN_with_PSK "wikilink")

[route-based VPN using VTI](route-based_VPN_using_VTI "wikilink")

[EoIP shared ethernet LAN using
IPsec](EoIP_shared_ethernet_LAN_using_IPsec "wikilink")

[subnet to subnet using NAT](subnet_to_subnet_using_NAT "wikilink")

[SElinux and Labeled IPsec
VPN](SElinux_and_Labeled_IPsec_VPN "wikilink")

# VPN server for VPN client configurations

[VPN server for remote clients using
IKEv2](VPN_server_for_remote_clients_using_IKEv2 "wikilink")

[VPN server for remote clients using IKEv2 split
VPN](VPN_server_for_remote_clients_using_IKEv2_split_VPN "wikilink")

[VPN server for remote clients using IKEv1 XAUTH with
Certificates](VPN_server_for_remote_clients_using_IKEv1_XAUTH_with_Certificates "wikilink")

[VPN server for remote clients using IKEv1 XAUTH with
PSK](VPN_server_for_remote_clients_using_IKEv1_XAUTH_with_PSK "wikilink")

[VPN server for remote clients using IKEv1 with
L2TP](VPN_server_for_remote_clients_using_IKEv1_with_L2TP "wikilink")

[libreswan as client to a Cisco (ASA or VPN3000)
server](libreswan_as_client_to_a_Cisco_(ASA_or_VPN3000)_server "wikilink")

[IKEv1 XAUTH with Google-Authenticator One Time Passwords
(OTP)](IKEv1_XAUTH_with_Google-Authenticator_One_Time_Passwords_(OTP) "wikilink")

[IKEv1 XAUTH with FreeOTP and
FreeIPA](IKEv1_XAUTH_with_FreeOTP_and_FreeIPA "wikilink")

[subnet extrusion](subnet_extrusion "wikilink")

# VPN configurations to connect to cloud providers

[Opportunistic IPsec mesh for Amazon EC2 instances on
AWS](https://aws.amazon.com/quickstart/architecture/libreswan-ipsec-mesh/)

[Creating a Secure Connection Between Oracle Cloud Infrastructure and
Other Cloud Providers with
Libreswan](https://docs.cloud.oracle.com/iaas/Content/Network/Concepts/libreswan.htm)

[Using libreswan in OpenStack as
VPNaaS](https://wiki.openstack.org/wiki/Neutron/VPNaaS/HowToInstall)

[High Availability / Failover VPN in AWS using
libreswan](High_Availability_/_Failover_VPN_in_AWS_using_libreswan "wikilink")

[Microsoft Azure
configuration](Microsoft_Azure_configuration "wikilink")

[OpenShift Cloud Encryption with
libreswan](https://docs.openshift.com/container-platform/3.3/admin_guide/ipsec.html)

# Libreswan's Test Cases

Libreswan's
[testsuite](https://github.com/libreswan/libreswan/tree/main/testing/pluto/TESTLIST)
is also a good source of examples. Especially when looking for something
demonstrating a more esoteric feature or option.

In addition, the [test results](https://testing.libreswan.org/) are
published [nightly](https://testing.libreswan.org/current) (see also
[Test Suite](Test_Suite "wikilink")).

# Misc items

[Using Apache to serve PKCS#12 format .p12
files](Using_Apache_to_serve_PKCS#12_format_.p12_files "wikilink")

[RFC 8229 - TCP support for IKEv2 and
ESP](RFC_8229_-_TCP_support_for_IKEv2_and_ESP "wikilink")