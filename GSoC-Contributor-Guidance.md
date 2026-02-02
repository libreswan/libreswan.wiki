Submissions must comply to all GSoC rules.  We strongly urge any
interested students to read up on the [previous student
projects](./Completed-Projects) and the [project
ideas](./GSoC-2026-Project-Ideas).  In addition we welcome new ideas
too (it is not required to pick one of these ideas) (for instance,
other draft RFCs can be found
[here](https://datatracker.ietf.org/wg/ipsecme/documents/))!

Submissions that tend to be accepted and successful are those that
show from the start that the student is putting in the time to
understand the concepts.  You don't have to be an expert already, and
you can contact us at gsoc at libreswan dot org for questions.
Mentors like to see students that have put in some work to understand
and try things.  It is the only reliable metric we have for new people
to indicate how serious they are to take on a project for the summer.
If implementing an RFC, read the RFC and ask us any questions you
have.  Have a look at the [code
base](https://github.com/libreswan/libreswan) structure in general,
look at our [test framework](./Testing).  If you don't have VPN/IPsec
experience, we are happy to give you a client configuration to gain
experience using libreswan to a real VPN server.

#### What do we mean by Skills?

Each project lists both required and recommended skills.  If you're wondering what we mean, see below.

##### Required Skills

_C_: in addition to writing new code, you should have some experience understanding and modifying existing code

_UNIX programming_: you should have some experience with developing software on, and targeted at, UNIX like systems (Linux, *BSD); for instance, any of Make, /bin/sh, the C library, text editors, git, pthreads

##### Recommended Skills

_Network protocols_: the IKE protocol is built on IP; we're looking for familiarity with networking concepts in general, and specific protocols such as UDP (often covered by a Networking course)

_Cryptographic fundamentals_: the IKE protocol relies on cryptography; we're looking for familiarity with principals such as Integrity, Security, and Authentication (often covered by an Introduction to Cryptography course)

_RFC interpretation_: RFCs (Request For Comment) documents are both low-level and technically detailed; we're looking for experience understanding and implementing code using technical specification as the reference

_BSD networking_, _Linux networking_: familiarity with using command line networking tools, for instance to configure network interfaces and manage routes

_PFKEY_V2_: this is the kernel interface that Libreswan uses on BSD; FreeBSD, NetBSD, and OpenBSD all have their differences which is why we suggest focusing on one of the BSDs initially

_XFRM_: this is the kernel interface that Libreswan uses on Linux


Finally, good luck, and happy coding.
