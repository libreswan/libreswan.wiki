## Current Network Topology

### Network:

Each host and network is assigned a unique number:

```
                NEW         OLD
DARKNET:   1  198.18.1            - rise set
INTERNET:  2  198.18.2  / 192.1.2 - nic east west
NICNET:    3  198.18.3  / 192.1.3 - nic north road
NORTHNET: 66  198.18.66 / 192.0.3 - north pole
EASTNET:  20  198.18.20 / 192.0.2 - east rise
WESTNET:  40  198.18.40 / 192.0.1 - west set

EAST:     23
WEST:     45
RISE:     12
SET:      15
POLE:     90
NIC:     254
ROAD:    209
```

The test framework tries to use the benchmarking network
`198.18.0.0/15`.  It's divided into:

- 198.19/16: gateway to the web
  + assigned to `swandefault`
  + handed out using DHCP

- 198.18/16: is available for internal networks

  + `198.18.N.N/24` and `2001:db8:N::N/64` are used for ipsec
  interfaces

  + `198.18.?.N/24` and `2001:db8:?::N/64` are used as host interfaces

  + `198.18.?.254/24` and `2001:db8:?::254/64` are used for EAST's,
  WEST's, NIC's, and NORTH's private networks

Unfortunately it also uses several assigned address ranges (see below)
which needs to be fixed.

See [Special-Purpose IP Address
Registries](https://www.rfc-editor.org/rfc/rfc6890):

- [IPv4 Address Blocks Reserved for
  Documentation](https://www.rfc-editor.org/rfc/rfc5737) reserves
  192.0.2.0/24 (TEST-NET-1), 198.51.100.0/24 (TEST-NET-2), and
  203.0.113.0/24 (TEST-NET-3)

  + with `/24` or 256 addresses each, these ranges are too small; just
  `swandefault` hands out 1000s of addresses.

- [IPv6 Address Prefix Reserved for
  Documentation](https://www.rfc-editor.org/rfc/rfc3849) reserves
  2001:DB8::/32

  + already in use, ya!

- [Benchmarking Methodology for Network Interconnect
  Devices](https://www.rfc-editor.org/rfc/rfc2544) reserves
  198.18.0.0/15.

  + where we're going

### File access:

- the Linux domains use 9p

- the BSD domains use NFS to access the HOST via an extra bonus
  interface

### Host naming

- the Linux domains (except Alpine) use kernel systemd boot parameters

- the rest use boot scripts

### The Diagram

```
LEFT                                                              RIGHT

                           POLE--(eth1)198.19/16
                          (eth0)
                    2001:db8:66::90/64
                      198.18.66.90/24
                            |
192.0.3.0/24 ---------------+----NORTHNET---------+-- 2001:db8:0:3::/64             NORTHNET owned by:
(198.19.66)                                       |   (2001:db8:66)                   elevatedcomputing.com?
                                                  |                                 rename to:
                                                  |                                   198.18.66
                                                  |                                   2001:db8:66
                                        2001:db8:0:3::254/64
                                             192.0.3.254/24
                                         (2001:db8:66::254/64)
                                           (198.18.66.254/24)
                                                (eth0)
                 ROAD--(eth1)198.19/16          NORTH--(eth2)198.19/16
                (eth0)                          (eth1)
         (2001:db8:3::209/64)            (2001:db8:3::33/64)
           (198.18.3.209/24)               (198.18.3.33/24)
        2001:db8:1:3::209/64            2001:db8:1:3::33/64
             192.1.3.209/24                  192.1.3.33/24
                  |                               |
192.1.3.0/24 -----+-----NICNET-----+----NICNET----+-- 2001:db8:1:3::/64             NICNET owned by:
(198.18.3)                         |                  (2001:db8:3)                      raytheon.com
                                   |                                                rename to:
                                   |                                                  198.18.3
                                   |                                                  2001:db8:3
                         2001:db8:1:3::254/64
                              192.1.3.254/24
                          (2001:db8:3::254/64)
                            (198.18.3.254/24)
                                 (eth2)
                                  NIC--(eth0)198.19/16
                                 (eth1)
                          (2001:db8:2::254/64)
                            (198.18.2.254/24)
                         2001:db8:1:2::254/24
                              192.1.2.254/64
                                   |
192.1.2.0/24 ----INTERNET-----+----+------INTERNET--------+----- 2001:db8:1:2::/64  INTERNET owned by:
(198.18.2)                    |                           |      (2001:db8:2)         raytheon.com
                              |                           |                         rename to:
                              |                           |                           198.18.2
                              |                           |                           2001:db8:2
                              |                 2001:db8:1:2::23/64
                              |                      192.1.2.23/24
                              |                  (2001:db8:2::23/64)
                              |                    (198.18.2.23/24)
                              |                         (eth1)
                              |  198.18.23.23/24(ipsec)--EAST--(eth2)198.19/16
                              |  2001:db8:23::23/64     (eth0)
                              |                  (2001:db8:2::254/64)
                              |                   (198.182.2.254/24)
                              |                 2001:db8:0:2::254/64
                              |                      192.0.2.254/24
                              |                           |
                              |   192.0.2.0/24 --EASTNET--+---+---- 2001:db8:0:2::/64 EASTNET rename:
                              |   (198.18.20)                 |     (2001:db8:20)       TEST-NET-1
                              |                               |                       to:
                              |                               |                         198.19.20
                              |                               |                         2001:db8:20
                              |                               |
                              |                     2001:db8:0:2::12/64
                              |                          192.0.2.12/24
                              |                      (2001:db8:20::12/64)
                              |                        (198.18.20.12/24)
                              |                             (eth1)
                              |      198.18.12.12/24(ipsec)--RISE--(eth2)198.19/16
                              |      201:db8:12::12/64      (eth0)
                              |                       2001:db8:1::12/64
                              |                         198.18.1.12/24
                              |                               |
                    2001:db8:1:2::45                          |
                         192.1.2.45                           |
                     (2001:db8:2::45/64)                      |
                       (198.18.2.45/24)                       |
                            (eth1)                            |
     198.18.45.45/24(ipsec)--WEST--(eth2)198.19/16            |
     2001:db8:45::45/64     (eth0)                            |
                     (2001:db8:40::254/64)                    |
                       (198.18.40.254/24)                     |
                    2001:db8:0:1::254/64                      |
                         192.0.1.254/24                       |
                              |                               |
192.0.1.0/24 -----WESTNET-----+-+---- 2001:db8:0:1::/64       |                       WESTNET owned by:
(198.18.40)                     |     (2001:db8:40)           |                         elevatedcomputing.com
                                |                             |                       rename to:
                                |                             |                         198.18.40
                                |                             |                         2001:db8:40
                                |                             |
                      2001:db8:0:1::15/64                     |
                           192.0.1.15/24                      |
                       (2001:db8:40::15/64)                   |
                         (198.18.40.15/24)                    |
                              (eth1)                          |
       198.18.15.15/24(ipsec)--SET--(eth2)198.19/16           |
       2001:db8:15::15/64     (eth0)                          |
                        2001:db8:1::15/64                     |
                          198.18.1.15/24                      |
                                |                             |
198.18.1.0/24 ------DARKNET-----+----------DARKNET------------+----- DARKNET -- 2001:db8:1::/64  (OK)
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