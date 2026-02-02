_For a list of past projects completed by students (sponsored by GSoC
and others) see [Completed Projects](./Completed-Projects)._

_For pointers what we're looking for in applications see [Submission
Guidelines](./GSoC-Submission-Guidelines)._

## Implement RFC draft [Announcing Supported Authentication Methods in IKEv2](https://tools.ietf.org/html/draft-smyslov-ipsecme-ikev2-auth-announce)

**Required Skills:** BSD networking, C, shell scripting, RFC
interpretation

**Libreswan Mentors:** Andrew Cagney

**Project size** 170 hours

**Difficulty** Medium

### Description

Implement the IKEv2 extension for multiple supported authentication
modes.

Currently, both peers will present their authentication method
independently.  These authentication methods might not be the same.
Depending on the received authentication method support received from
the peer, adjust the authentication if multiple are supported.
Additionally, if the authentication method uses certificates, filter
the allowed authentication methods based on the algorithms used in the
certificate chain. The internet standards draft is still in the early
stage of discussion at the IETF, so someone implementing this might
find issues with the draft protocol for which they would need to
communicate with the author of the draft to resolve.

The deliverables are:

- a test demonstrating an auth neogitation between two Libreswan peers

- (if time permits) a test demonstrating auth negotiation between an
  alternative IKE daemon

## Implement RFC draft [Downgrade Prevention for the Internet Key Exchange Protocol Version 2 (IKEv2)](./https://datatracker.ietf.org/doc/draft-ietf-ipsecme-ikev2-downgrade-prevention)

**Required Skills:** BSD networking, C, kernel coding, python, shell
scripting

**Libreswan Mentors**: Andrew Cagney

**Project size** 120 hours

**Difficulty** Medium

### Description

IKEv2, when authenticating a peer, uses only two of the four messages
that have been exchanged during the IKE negotation when computing the
MAC that is signed.  This proposed RFC adds an extension so that an
authenticated peer uses all four of the exchanged messages in the MAC
calculation.

The deliverables are:

- test demonstrating an exchange using the new authentication method

## Add HOST-TO-HOST support on BSD

**Required Skills:** BSD networking, C, kernel coding, python, shell
scripting

**Libreswan Mentors**: Andrew Cagney

**Project size** 120 hours

**Difficulty** Medium

### Description

With a host-to-host connection between two peers, all traffic (with
the exception of IKE control messages) is encapsulated in ESP.

While this feature is supported on Linux, support is missing in
Libreswan on the BSDs (FreeBSD, NetBSD, and OpenBSD).

The deliverable are:

- a test case demonstrating host-to-host communication on a BSD system

- (if time permits) test case demonstrating support on other BSD
  systems
