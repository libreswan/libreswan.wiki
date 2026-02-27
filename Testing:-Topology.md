## Current Network Topology

### Network:

Each machine is assigned a number: EAST: 23; WEST: 45; RISE: 12; SET: 15; NORTH: 33; NIC: 254; ROAD: 209

The test framework tries to use the benchmarking network 198.18.0.0/15 divided into:

- 198.19.0.0/16 is assigned to swandefault and handed out using DHCP

- 198.18.0.0/16 is available for internal networks

- 198.18.N.N/24 is used for ipsec interfaces

Unfortunately it also uses several assigned address ranges (see below) which needs to be fixed.  The suggestion is to use:

- 198.19.128.0/15 for DHCP - that's 32k addresses
- 198.19.N.254/24 for "private networks" found behind NORTH, EAST, WEST

See [Special-Purpose IP Address Registries](https://www.rfc-editor.org/rfc/rfc6890):
- [IPv4 Address Blocks Reserved for Documentation](https://www.rfc-editor.org/rfc/rfc5737) reserves 192.0.2.0/24 (TEST-NET-1), 198.51.100.0/24 (TEST-NET-2), and 203.0.113.0/24  (TEST-NET-3)
- [IPv6 Address Prefix Reserved for Documentation](https://www.rfc-editor.org/rfc/rfc3849) reserves 2001:DB8::/32
- [Benchmarking Methodology for Network Interconnect Devices](https://www.rfc-editor.org/rfc/rfc2544) reserves 198.18.0.0/15.

### File access:

- the Linux domains use 9p

- the BSD domains use NFS to access the HOST via an extra bonus interface

### The Diagram

```
 LEFT                                                              RIGHT
 
 192.0.3.0/24 -------------------------------------+-- 2001:db8:0:3::/64             owned by:
                                                   |                                   elevatedcomputing.com?
                                                   |                                 rename to 198.19.33
                                           2001:db8:0:3::254
                                              192.0.3.254
                                                 (eth0)
                  ROAD                           NORTH---[(eth2)198.19/16]
                 (eth0)---[(eth1)198.19/16]      (eth1)
              192.1.3.209                     192.1.3.33
           2001:db8:1:3::209             2001:db8:1:3::33
                   |                               |
 192.1.3.0/24 -----+----------------+--------------+-- 2001:db8:1:3::/64             owned by:
                                    |                                                  raytheon.com
                                    |                                                rename to 198.18.3
                            2001:db8:1:3::254
                               192.1.3.254
                                  (eth2)
                                   NIC---(eth0)198.19/16
                                  (eth1)
                             192.1.2.254
                            2001:db8:1:2::254
                                    |
 192.1.2.0/24 -----------------+----+----------------------+----- 2001:db8:1:2::/64  owned by:
                               |                           |                           raytheon.com
                               |                           |                         rename to 198.18.2
                               |                   2001:db8:1:2::23
                               |                      192.1.2.23
                               |                         (eth1)
                               |  198.18.23.23/24(ipsec)--EAST--[(eth2)198.19/16]
                               |                         (eth0)
                               |                        192.0.2.254
                               |                   2001:db8:0:2::254
                               |                           |
                               |                           |
                       2001:db8:1:2::45                    |
                            192.1.2.45                     |
                             (eth1)                        |
      198.18.45.45/24(ipsec)--WEST--[(eth2)198.19/16]      |
                             (eth0)                        |
                            192.0.1.254                    |
                       2001:db8:0:1::254                   |
                               |                           |
                               |       192.0.2.0/24 -------+---+-- 2001:db8:0:2::/64   TEST-NET-1
                               |                               |                       rename to 198.19.23
                               |                               |
                               |                     2001:db8:0:2::12/64
                               |                        192.0.2.12/24
                               |                             (eth1)
                               |      198.18.12.12/24(ipsec)--RISE--(eth2)198.19/16
                               |                             (eth0)
                               |                       2001:db8:1::12/64
                               |                         198.18.1.12/24
                               |                               |
 192.0.1.0/24 -----------------+-+---- 2001:db8:0:1::/64       |                       owned by:
                                 |                             |                         elevatedcomputing.com
                                 |                             |                       rename to 198.19.45
                        001:db8:0:1::15/64                     |
                            192.0.1.15/24                      |
                               (eth1)                          |
        198.18.15.15/24(ipsec)--SET--(eth2)198.19/16           |
                               (eth0)                          |
                         2001:db8:1::15/64                     |
                         198.18.1.15/24                        |
                                 |                             |
 198.18.1.0/24 ------------------+-----------------------------+----- 2001:db8:1::/64  (OK)
```

### Additional old diagrams

#### Hand sketch of network

![Hand Sketch of the Test Network](./images/Testnet-sketch.png)

#### Older diagram

![Network Diagram](./images/Testnet-20201027.png)

![Also](./images/Testnet-20240524.png)

#### FreeSWAN's Test Network

![FreeSWAN Network Diagram](./images/Testnet-FreeSWAN.png)

[FreeSWAN Network FIG](./images/Testnet-FreeSWAN.fig)