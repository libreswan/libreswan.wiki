Some features only work with specific kernels.  Here's a brief list
showing which features are supported by which kernels (and when known
the first working version).  Blank means support status is unknown.

| RFC | Feature | Linux | FreeBSD | NetBSD | OpenBSD | Comments |
|-----|---------|-------|---------|--------|---------|----------|
| | ipsec interface | Yes | Yes | Yes | Yes
| | ipsec-interface w/ IPv4+IPv6 through single SA | Yes | | No | |
| | All combinations of IPv4, IPv6, IPCOMP, TRANSPORT, TUNNEL | 6.3? | | 10.0 | |
| | ESP without sliding window |
||
| [RFC 6479](https://datatracker.ietf.org/doc/rfc6479) | IPsec Anti-Replay Algorithm without Bit Shifting
| [RFC 9478](https://datatracker.ietf.org/doc/rfc9478) | Labeled IPsec Traffic Selector Support for the Internet Key Exchange Protocol Version 2 (IKEv2) | Yes | | | | Does anyone care?
| [RFC 4304](https://datatracker.ietf.org/doc/4304) | Extended Sequence Numbers | Yes | Yes | No | Yes |
| [RFC 9347](https://datatracker.ietf.org/doc/rfc9347) | Aggregation and Fragmentation Mode for Encapsulating Security Payload (ESP) and Its Use for IP Traffic Flow Security (IP-TFS) | 6.14 |
| [RFC 9329](https://datatracker.ietf.org/doc/rfc9329) | TCP Encapsulation of Internet Key Exchange Protocol (IKE) and IPsec Packets  | 5.1
| [draft](https://datatracker.ietf.org/doc/draft-ietf-ipsecme-eesp) | Enhanced Encapsulating Security Payload (EESP)
