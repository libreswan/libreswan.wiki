Submissions must comply to all GSoC rules.

We strongly urge you to read up on the [previous student
projects](./Completed-Projects).

Here are our suggested next steps for submitting a proposal:

- send us an e-mail at **gsoc at libreswan.org** (the archives are not
  public)

  Let us know who you are and the project that has caught your eye.

  If you have questions, please feel free to send them to **gsoc@**.

  We can also be contacted on the [developer mailing
  list](https://lists.libreswan.org/mailman/listinfo/swan-dev) or the
  **\#libreswan** channel on the **LiberaChat IRC** network.

  Please resist the temptation to contact individual developers
  directly.

- see if you can get Libreswan working on your machine

  Most Linux distros, and FreeBSD, provide a libreswan package.  On
  NetBSD see pkgsrc/wip/libreswan-5.  On OpenBSD you'll need to build
  from source.

  If you don't have VPN/IPsec experience, we are happy to give you a
  client configuration to gain experience using libreswan to a real
  VPN server.

- look through the [IKEv2
  RFC](https://datatracker.ietf.org/doc/html/rfc7296)

  To make the reading less dry, you could try aligning Libreswan's
  console log messages with the RFC.  For instance, in
  [ikev2-04-basic-x509](https://testing.libreswan.org/v5.3-1946-gf60e40255a/ikev2-04-basic-x509/)
  look at the lines that follow `initiating IKEv2 connection to
  192.1.2.23 using UDP`.

- look through the [source
  code](https://github.com/libreswan/libreswan) and [test
  framework](./Testing).

  (if you haven't already) Create a local copy and try building.

  One way to get more familiar with the source code is to, using the
  log messages from Libreswan establishing a connection as a point,
  try tracing how Libreswan works.

  Another way is to look through Libreswan's bug database for a task
  or bug to dig into.  Just remember: tasks are often heavy on assumed
  context (if prompted we can provide details); and seemingly trivial
  tasks (such as output tweaks) can require a deceptive amount of work
  (such as testsuite updates).

- get yourself setup on github

  We're assuming development will happen on github.  If that isn't
  going to be possible, let us know and we'll make other arangements.

- review the Preferred Skills

  The Prefered Skills list is a good starting point for further
  reading.

- prepare your submission

  Please address the required an preferred skills.

  Please include a weekly schedule with clear milestones and
  deliverables.

Submissions that tend to be accepted and successful are those that
show from the start that the student is putting in the time to
understand the concepts (you don't have to be an expert already).
Mentors like to see students that have put in some work to understand
and try things.  It is the only reliable metric we have for new people
to indicate how serious they are to take on a project for the summer.
If implementing an RFC, read the RFC and ask us any questions you
have.


### Glossary

#### What do we mean by Difficulty?

##### Easy (90 hours)

There's a narrow skill set, and the project is relatively self
contained.

For instance, a project modifying the build system, has no expectation
that you come up-to-speed with the internals of Libreswan.

Except for Proof-Of-Concepts, we don't anticipate problems when
merging the completed project into mainline.

##### Medium (175 hours)

The project is technical.

We assume time will be spent coming up to speed both with Libreswan's
code and, where needed, concepts from Recommended Skills list.  For
the most part, the work should be able to leverage existing code (and
not involve major internal changes).  Since the mentors have a good
grasp of the work involved, they can provide plenty of guidance.

Except for Proof-Of-Concepts, we don't anticipate significant problems
when merging the completed project into mainline.

##### Hard (350 hours)

The project is technically challenging.

The work will involve research, design, and significant changes to
Libreswan (and potentially, other libraries).  While the mentors have
a broad understanding of the technical area, they are looking for you
to flesh out the details, come up with working and tested code, and
provide recommended next steps.

Since a successful project may identify additional changes to
Libreswan (pluto), merging may not be straight forward.

For instance, before merging the [Session
Resumption](./Completed-Projects:-Session-Resumption) project we
changed the way Libreswan (pluto) implements an exchange, and before
merging [Extend RFC-7427 Signature Authentication support to IKEv2
with
EDDSA](./Completed-Projects:-Extend-RFC-7427-Signature-Authentication-support-to-IKEv2-with-EDDSA)
we changed the way Signature Message Authentication Code (MAC) is
computed.


#### What do we mean by Skills?

Each project lists both required and recommended skills.  If you're
wondering what we mean, see below.

##### Required Skills

###### C

In addition to writing new code, we're looking for experience
understanding and modifying existing code.

###### UNIX programming

We're looking for experience with developing software on, and targeted
at, UNIX like systems (Linux, *BSD); some of the tools we use are
Make, /bin/sh, the C library, text editors, git, pthreads, libevent,
libnss (mozilla), so any familiarity in these areas is useful.

##### Recommended Skills

We're looking for some familarity.  More importantly we're looking for
a willingness to learn.

###### Network protocols

The IKE protocol is built on IP; we're looking for familiarity with
networking concepts in general, and specific protocols such as UDP
(often covered by a Networking course)

###### Cryptographic fundamentals

The IKE protocol relies on cryptography; we're looking for familiarity
with basic concepts such as Integrity, Security, and Authentication
(if you've completed an _Introduction to Cryptography_ course then
you're more than qualified).  Libreswan uses the NSS library from
Mozilla.

###### RFC interpretation

RFCs (Request For Comment) documents are both low-level and
technically detailed; we're looking for experience understanding and
implementing code using technical specification as the reference.

###### BSD networking
###### Linux networking

Familiarity with using command line networking tools, for instance to
configure network interfaces and manage routes.

###### PFKEY_V2

This is the kernel interface that Libreswan uses on BSD; FreeBSD,
NetBSD, and OpenBSD all have their differences which is why we suggest
focusing on one of the BSDs initially

###### XFRM

This is the kernel interface that Libreswan uses on Linux.


Finally, good luck, and happy coding.
