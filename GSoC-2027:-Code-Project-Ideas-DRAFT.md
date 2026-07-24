[Libreswan](http://github.com/libreswan) is an [Internet Key
Exchange](https://www.rfc-editor.org/rfc/rfc7296.html) (IKE)
implementation that runs on Linux, FreeBSD, NetBSD
and OpenBSD.

While the original IKE and IPsec protocols were drafted in 1998, the
need to deal with an ever changing and increasingly hostile world,
drives the continuous evolution of these standards.  New features,
such as hybrid post-quantum key exchange, are being added; while old
features, such as support for weak cryptographic algorithms are been
removed.  For more background on Libreswan see the [History
Page](./FAQ:-History).

The Project Ideas listed below have been selected by Libreswan's core
developers with this evolution in mind.  They provide both a technical
challenge, and a way to participate in The Internet's development.
The mentors also have a personal interest in seeing these projects
through to completion.

If you see a project that looks interesting, or you just have
questions, then see the [Contributor
Guidance](./GSoC-2026:-Contributor-Guidance-FINAL) for next steps.

It isn't a requirement at you pick one of the ideas below - we also
welcome new ideas.  For instance, additional draft RFCs that could
form the basis of a project can be found
[here](https://datatracker.ietf.org/wg/ipsecme/documents/))!

## Use all exchanged messages when computing the authentication MAC

**Required Skills:** C, UNIX programming

**Preferred Skills:** Network protocols, Cryptographic fundamentals,
RFC interpretation, GIT

**Libreswan Mentors:** Andrew Cagney

**Project size:** 90 hours

**Difficulty:** Easy

**Draft RFC:** [Downgrade Prevention for the Internet Key Exchange
Protocol Version 2
(IKEv2)](https://datatracker.ietf.org/doc/draft-ietf-ipsecme-ikev2-downgrade-prevention)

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

- additions to the test-suite

The proposal should address each of these areas.

### Implementation

- add connection parameter `ike-sa-init-full-transcript-auth=...` to keywords; document

  Minimal is:

  + auto (negotiate)
  + no (do not negotiate)
  + yes - propose, must agree

  But I would suggest investigating:

  + an option to propose/agree but choose NO regardless
  + an option to not propose/agree, but choose YES regardless

  Minimum commits:

  + keyword addition
  + documentation addition
  + addconn-NN- test demonstrating value reaching pluto

  _Note: separate to this there are cleanup opportunites:

  + all negotiated notifications should have these values
  + have repeated rfc=... or notification=... that accumulate notifications
  + left/right?

  _This parameter could be used as an initial prototype for these
  ideas._

- add IKE_SA_INIT_FULL_TRANSCRIPT_AUTH to IKE_SA_INIT negotiation

  Minimum commits:

  + code implementing negotiation
  + test additions demonstrating failed negotiation

  There's boiler plate code to copy/paste.

  _Note: separate to this there's cleanup opportunities:_

  + currently each notification is a brute force addition; it should
    be a table

  _This parameter could be used as an initial prototype for these
  ideas._

- modify IKE_SA_INIT to compute the new signed octets

  Need to search these directions:

  + inbound
  + outbound

  + initiator->responder
  + responder->initiator

  One code path contains extract_v2AUTH_blobs(), another contains
  submit_v2_auth_signature().

  PSK and PKI may also have different code paths

  The code doing the calculation can already be found in
  IKE_INTERMEDIATE.

- modify IKE_SESSION_RESUME paths to compute the new hash

  + record the decision from IKE_SA_INIT in the resume payload
  + compute hash based on resume payload

- add tests demonstrating pluto-pluto with both PKI and PSK

  since they seem to have different paths

- add tests demonstrating interop with StrongSwan or Elvis or ...

Loosely based on Shahrin Fatima's proposal.
