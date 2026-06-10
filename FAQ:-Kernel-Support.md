Some features only work with specific kernels.  Here's a brief list
showing which features are supported by which kernels (and when known
the first working version).  Blank means support status is unknown.

| RFC | Feature | Linux | FreeBSD | NetBSD | OpenBSD |
|-----|---------|-------|---------|--------|---------|
| ipsec-interface w/ IPv4+IPv6 through single SA | Yes | | No | |
| All combinations of IPv4*IPv6*IPCOMP*TRANSPORT*TUNNEL | 6.3? | | 10.0 | |
||
| [RFC 4304](https://datatracker.ietf.org/doc/4304) | Extended Sequence Numbers | Yes | Yes | No | Yes |
| [draft](https://datatracker.ietf.org/doc/draft-ietf-ipsecme-eesp) | Enhanced Encapsulating Security Payload (EESP)
| [RFC 9347](https://datatracker.ietf.org/doc/rfc9347) | Aggregation and Fragmentation Mode for Encapsulating Security Payload (ESP) and Its Use for IP Traffic Flow Security (IP-TFS) | 6.14 |
| [RFC 9329](https://datatracker.ietf.org/doc/rfc9329) | TCP Encapsulation of Internet Key Exchange Protocol (IKE) and IPsec Packets  | 5.1
