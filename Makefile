all: HOWTO.md Testsuite.md

HOWTO = $(subst :,\:,$(wildcard HOWTO:*.md))

TITLES = sed \
	-e 's;.md$$;;' \
	-e 'h' \
	-e 's;-; ;g' \
	-e 's;[^:]*: \(.*\);\#\# [\1];' \
	-e 'G' \
	-e 's;\n\(.*\);(./\1);'

HOWTO.md: $(HOWTO) Makefile
	ls HOWTO:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@

TESTSUITE = $(subst :,\:,$(wildcard Testsuite:*.md))

Testsuite.md: $(TESTSUITE) Makefile
	ls Testsuite:*.md | $(TITLES) > $@.tmp
	mv $@.tmp $@
