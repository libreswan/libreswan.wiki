_See [Completed Projects](./Completed-Projects) for a list of
past projects completed by students (sponsored by GSoC and others)._

While IKE and IPsec have been around since 1998, like SSL/TLS, the
protocols are still evolving and getting new features to deal with an
ever changing world. The Libreswan Project's core developers have come
up with a list of projects that they believe would be interesting for
students to work on. The mentors have a personal interest in these
projects as well.  If any of these projects look interesting to you,
feel free to contact the developers either on the [developer
mailinglist](https://lists.libreswan.org/mailman/listinfo/swan-dev) or
the **\#libreswan** channel on the **LiberaChat IRC** network.  You
can also email **gsoc@libreswan.org** with any questions you have or
if you would like to introduce yourself.

## Proposal submissions

Submissions must comply to all GSoC rules. We strongly urge any
interested students to read up on the previous student projects and
the below project ideas.  In addition to the below we welcome new
ideas too (it is not required to pick one of these ideas)!

## Project Ideas

### Implement Announcing Supported Authentication Methods in IKEv2

**Required Skills:** BSD networking, C, shell scripting, RFC
interpretation

**Libreswan Mentors:** Andrew Cagney

**Project size** 170 hours

**Difficulty** Easy

#### Description

Implement the IKEv2 extension for multiple supported authentication
modesls, see
<https://tools.ietf.org/html/draft-smyslov-ipsecme-ikev2-auth-announce>

Currently, both peers will present their authentication method
independently. These authentication methods might not be the same.
Depending on the received authentication method support received from
the peer, adjust the authentication if multiple are supported.
Additionally, if the authentication method uses certificates, filter
the allowed authentication methods based on the algorithms used in the
certificate chain. The internet standards draft is still in the early
stage of discussion at the IETF, so someone implementing this might
find issues with the draft protocol for which they would need to
communicate with the author of the draft to resolve.

### Implement HOST-TO-HOST on BSD

**Required Skills:** BSD networking, C, kernel coding, python, shell
scripting

**Libreswan Mentors**: Andrew Cagney

**Project size** 120 hours

**Difficulty** Easy

#### Description

With a host-to-host connection between two peers, all traffic (with
the exception of IKE control messages) is encapsulated in ESP.

While this feature works on Linux, support is missing on the BSDs
(FreeBSD, NetBSD, and OpenBSD).  Using Linux as a reference, the developer should

The deliverable are:

- a test case demonstrating host-to-host communication on a BSD system
  see the KVM test framework in the WIKI

- changes to pluto to add the missing functionality
