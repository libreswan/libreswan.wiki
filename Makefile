MD = HOWTO.md Testsuite.md Internals.md GSoC.md Meetup.md Security.md

.PHONY: all

all: $(MD)

.PHONY: clean
clean:
	rm -f $(MD)

HOWTO = $(subst :,\:,$(wildcard HOWTO:*.md))

TITLES = sed \
	-e 's;.md$$;;' \
	-e 'h' \
	-e 's;-; ;g' \
	-e 's;[^:]*: \(.*\);\#\#\# [\1];' \
	-e 'G' \
	-e 's;\n\(.*\);(./\1);'

HOWTO.md: $(HOWTO) Makefile
	ls HOWTO:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

TESTSUITE = $(subst :,\:,$(wildcard Testsuite:*.md))

Testsuite.md: $(TESTSUITE) Makefile
	ls Testsuite:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

INTERNALS = $(subst :,\:,$(wildcard Internals:*.md))

Internals.md: $(INTERNALS) Makefile
	ls Internals:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

GSOC = $(subst :,\:,$(wildcard GSoC:*.md))

GSoC.md: $(GSOC) Makefile
	ls GSoC:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

MEETUP = $(subst :,\:,$(wildcard Meetup:*.md))

Meetup.md: $(MEETUP) Makefile
	ls Meetup:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

SECURITY = $(subst :,\:,$(wildcard Security:*.md))

Security.md: $(SECURITY) Makefile
	ls Security:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@
