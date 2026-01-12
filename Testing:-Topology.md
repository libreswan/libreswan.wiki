## Current Network Topology

- EAST, WEST, ROAD, NORTH, NIC are Linux (old Fedora) domains

- EAST, WEST, ROAD, NORTH access host using 9p fs

  Attempts to switch to virtio have so far failed.

- E, W, NIC, RISE, SET access host using NAT+NFS on if0 or 9p fs

  Can these switch to 9p fs eliminating need for if0(swandefault)?

  Can't re-order E, W interfaces to align with EAST, WEST during
  transmogrify as that complicates (breaks?) NFS

- The BSD domains use NFS, via an extra interface, to access the host.

```
 LEFT                                                              RIGHT

 192.0.3.0/24 -------------------------------------+-- 2001:db8:0:3::/64   (198.18.33)
                                                   |
                                           2001:db8:0:3::254
                                              192.0.3.254
                                                 (eth0)
                  ROAD                           NORTH
                 (eth0)                          (eth1)
              192.1.3.209                     192.1.3.33
           2001:db8:1:3::209             2001:db8:1:3::33
                   |                               |
 192.1.3.0/24 -----+----------------+--------------+-- 2001:db8:1:3::/64   (198.18.3)
                                    |
                            2001:db8:1:3::254
                               192.1.3.254
                                  (eth2)
                                   NIC---(eth0)198.19/24
                                  (eth1)
                             192.1.2.254
                            2001:db8:1:2::254
                                    |
 192.1.2.0/24 -----------------+----+----------------------+----- 2001:db8:1:2::/64 (198.18.2)
                               |                           |
                               |                   2001:db8:1:2::23
                               |                      192.1.2.23
                               |                         (eth1)
                               |  198.18.23.23/24(ipsec)--EAST--198.19/24(eth2?)
                               |                         (eth0)
                               |                        192.0.2.254
                               |                   2001:db8:0:2::254
                               |                           |
                               |                           |
                       2001:db8:1:2::45                    |
                            192.1.2.45                     |
                             (eth1)                        |
      192.18.45.45/24(ipsec)--WEST--(eth2)198.19/23        |
                             (eth0)                        |
                            192.0.1.254                    |
                       2001:db8:0:1::254                   |
                               |                           |
                               |                       TEST-NET-1
                               |       192.0.2.0/24 -------+---+-- 2001:db8:0:2::/64   (198.18.23)
                               |                               |
                               |                     2001:db8:0:2::12/64
                               |                        192.0.2.12/24
                               |                             (eth1)
                               |      198.18.12.12/24(ipsec)--RISE--(eth2)198.19/16
                               |                             (eth0)
                               |                       2001:db8:1::12/64
                               |                         198.18.1.12/24
                               |                               |
 192.0.1.0/24 -----------------+-+---- 2001:db8:0:1::/64       |       (198.18.45)
                                 |                             |
                        001:db8:0:1::15/64                     |
                            192.0.1.15/24                      |
                               (eth1)                          |
        192.18.15.15/24(ipsec)--SET--(eth2)198.19/16           |
                               (eth0)                          |
                         2001:db8:1::15/64                     |
                         198.18.1.15/24                        |
                                 |                             |
 198.18.1.0/24 ------------------+-----------------------------+----- 2001:db8:1::/64
```

## Problems with the existing Network

The current network has a number of limitations. This section
identifies those problems and proposes changes to address them:


- public networks are being used:

  192.0.1.0/24 is owned by elevatedcomputing.com

  192.1.2.0/24 is owned by raytheon.com

  192.1.3.0/24 is owned by raytheon.com

- using public interfaces means that they can't be used in
  documentation

see Ref <https://www.rfc-editor.org/rfc/rfc5737>
<https://www.rfc-editor.org/rfc/rfc3849>
<https://www.rfc-editor.org/rfc/rfc6890>

The suggestion is:

- use the benchmarking network 198.18.0.0/15

  aka 198.18.0.0 - 198.19.255.255

- reserve 198.19/16 for the gateway (done)

- revive \[sun\]RISE (behind EAST) and \[sun\]SET (behind WEST) (done)

- reserve a number N for each machine / network:

  EAST: 23; WEST: 45; RISE: 12; SET: 15; NORTH: 33; NIC: 254; ROAD:
  209

- use 198.18.2N.N/24 for IPsec Interfaces?

- use 192.18.1N.1N/24 for RISE and SET

It should look something like (but this still isn't fixed).

```
 LEFT                                                               RIGHT

 198.18.233.0/24 ----------------------------------+-------------- 2001:db8:233::/64
                                                   |
                                           2001:db8:233::254
                                             198.18.233.254
                                                 (eth0)
                       ROAD                      NORTH
                  198.18.3.209               198.18.3.33
                      (eth0)                     (eth1)
                2001:db8:3::209            2001:db8:3::33
                        |                          |
 198.18.3.0/24 ---------+----------------+---------+---------------- 2001:db8:3::/64
                                         |
                                 2001:db8:3::254
                                    198.18.3.254
                                       (eth2)
                                        NIC---(swan0)198.19/16
                                       (eth1)
                                   198.18.2.254
                                 2001:db8:2::254
                                         |
 198.18.2.0/24 ----------------+---------+-----------------+-------- 2001:db8:2::/64
                               |                           |
                               |                   2001:db8:2::23
                               |                     198.18.2.23
                               |                         (eth1)
                               |  198.18.23.23/24(ipsec)--EAST--(swan0?)198.19/24
                               |                         (eth0/2?)
                               |                     198.18.223.254
                               |                   2001:db8:0:223::254
                               |                           |
                       2001:db8:2::45                      |
                         198.18.2.45                       |
                             (eth1)                        |
      192.18.45.45/24(ipsec)--WEST--(swan0?)198.19/23      |
                             (eth0/2?)                     |
                         198.18.245.254                    |
                      001:db8:0:245::254                   |
                               |                           |
                               |       198.18.223.0/24 ----+---+-- 2001:db8:223::/64
                               |                               |
                               |                     2001:db8:223::12/64
                               |                         198.18.223.12/24
                               |                             (eth1)
                               |      198.18.12.12/24(ipsec)--RISE--(swan0)198.19/16
                               |                             (eth2)
                               |                       2001:db8:1::12/64
                               |                         198.18.1.12/24
                               |                               |
 198.18.245.0/24 --------------+-+---- 2001:db8:245::/64       |
                                 |                             |
                         2001:db8:245::15/64                   |
                           198.18.245.15/24                    |
                               (eth1)                          |
        192.18.15.15/24(ipsec)--SET--(eth0)198.19/16           |
                               (eth2)                          |
                         2001:db8:1::15/64                     |
                           198.18.1.15/24                      |
                                 |                             |
 198.18.1.0/24 ------------------+-----------------------------+----- 2001:db8:1::/64
```

## Additional old diagrams

### Hand sketch of network

![Hand Sketch of the Test Network](./images/Networksketch.png)

### Much older diagram

![Original Network Diagram](./images/Testnet.png)
