## Background

Yes, it's DocBook!

The original Libreswan documentation which dates back to the 1990's,
and like any good UNIX documentation, was written using nroff.

Then during the early 2000's, DocBook became flavour of the month
within sections of the Linux community.  It seems Libreswan was
dragged into this fad, and had its documentation converted; badly.

Since then, there's been a slow effort to clean things up.

So here we are.

## Entities

The documentation makes use of entities.  For instance, instead of
writing:

```
<literal>yes</literal>
```

just

```
&yes;
```

can be used.  The list so-far is in mk/entities.xml, but plenty are
missing.

## Historic Notes

Some ipsec.conf option descriptions include notes about their history.  For instance:

_The option ... was added in Libreswan 4.3_

_The option ... was deprecated in Libreswan 5.2_.

Old releases are, unfortunately, common.  Having documentation on when
features are added is always helpful (and a hint to update).

## There be dragons!

When a new feature is added it's often a good idea to, for the first
release, include a `<caution>` that it is still considered
experimental.
