Libreswan is an
[Internet Key Exchange](https://www.rfc-editor.org/rfc/rfc7296.html)
(IKE) implementation for Linux, FreeBSD, NetBSD and OpenBSD.

While the original IKE and IPsec protocols were drafted in 1998,
the need to deal with an ever changing and increasingly hostile world,
drives the continuous evolution of these standards.  New features, such as
hybrid post-quantum key exchange,
are being added; while old features, such as support for weak cryptographic
algorithms have been removed.

The Project Ideas listed below have been selected by Libreswan's core
developers with this evolution in mind.  They provide both a technical challenge,
and a way to participate in The Internet's development.
The mentors also have a personal interest in seeing these projects through to completion.

If you have any questions on a project,
please feel free to contact us; either on the [developer
mailing list](https://lists.libreswan.org/mailman/listinfo/swan-dev) or
the **\#libreswan** channel on the **LiberaChat IRC** network.  You can
also email **gsoc@libreswan.org** which is not public.

_If you haven't already, we encourage you to look through [past
projects](./Completed-Projects) completed by students._

Once you've found a project that seems interesting, then please see our
[Contributor Guidance](./GSoC-Contributor-Guidance) for next steps.

It isn't a requirement at you pick one of the ideas below - we also welcome new ideas.
For instance, additional draft RFCs that could form the basis of a project are found
[here](https://datatracker.ietf.org/wg/ipsecme/documents/))!  See above for how to
contact us with your idea.

_For some background on Libreswan see the [History](./History) page._

## Add Support For Announcing Authentication Methods To Libreswan

**Required Skills:** C, UNIX programming

**Preferred Skills:** Network protocols, Cryptographic fundamentals, RFC interpretation

**Libreswan Mentors:** Andrew Cagney, Paul Wouters

**Project size:** 175 hours

**Difficulty:** Medium

**Draft RFC:** [Announcing Supported Authentication Methods in IKEv2](https://tools.ietf.org/html/draft-smyslov-ipsecme-ikev2-auth-announce)

### Description

Currently, during an IKEv2 negotiation, both peers will select the
peer's authentication method independently.  These authentication
methods might not be the same.  Depending on the authentication method
support received from the peer, adjust the authentication if multiple
are supported.  Additionally, if the authentication method uses
certificates, filter the allowed authentication methods based on the
algorithms used in the certificate chain.

Please note that this is an internet standards draft.  Someone
implementing this might find issues with the draft protocol for which
they would need to communicate with the author of the draft to
resolve.

The deliverables are:

- addition to Libreswan's configuration (ipsec.conf), including
  documentation (ipsec.conf.8)

- modifications to negotiate the new mechanism

- modifications to select the applicable authentication method

- additions to the testsuite

The proposal should address each of these areas.


## Use all exchanged messages when computing the authentication MAC

**Required Skills:** C, UNIX programming

**Preferred Skills:** Network protocols, Cryptographic fundamentals, RFC interpretation

**Libreswan Mentors:** Andrew Cagney, Paul Wouters

**Project size:** 175 hours

**Difficulty:** Medium

**Draft RFC:** [Downgrade Prevention for the Internet Key Exchange Protocol Version 2 (IKEv2)](./https://datatracker.ietf.org/doc/draft-ietf-ipsecme-ikev2-downgrade-prevention)

### Description

IKEv2, when authenticating a peer, computes the MAC (message
authentication code) using only two of the four messages that have
been exchanged during the IKE negotiation.  This proposed RFC adds an
extension so that an authenticated peer uses all four of the exchanged
messages in the MAC calculation.

Please note that this is an internet standards draft.  Someone
implementing this might find issues with the draft protocol for which
they would need to communicate with the author of the draft to
resolve.

The deliverables are:

- addition to Libreswan's configuration (ipsec.conf), including
  documentation (ipsec.conf.8)

- modifications to negotiate the new mechanism

- modifications to (conditionally) compute the new MAC

- additions to the testsuite

The proposal should address each of these areas.


## Add HOST-TO-HOST support on BSD

**Required Skills:** C, UNIX programming

**Preferred Skills:** Network protocols, BSD networking, PFKEY_V2

**Mentors:** Andrew Cagney

**Project size:** 90 hours

**Difficulty:** Medium

### Description

With a host-to-host connection between two peers, all traffic (with
the exception of IKE control messages) is encapsulated in ESP.

While this feature is supported on Linux, support is missing in
Libreswan on the BSDs (FreeBSD, NetBSD, and OpenBSD).

The deliverable are:

- modification to the PFKEY V2 code to support host-to-host
  connections on at least one of FreeBSD or NetBSD

- additions to the testsuite

- (if time permits) modifications and testsuite additions for the
  remaining BSDs.

The proposal should address each of these areas.
