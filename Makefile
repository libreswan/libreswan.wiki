MD = HOWTO.md Testsuite.md Internals.md GSoC.md Meetup.md Security.md

.PHONY: all

all: $(MD) _Sidebar.asciidoc

.PHONY: clean
clean:
	rm -f $(MD)
	rm -f *.tmp

TITLES = sed \
	-e 's;.md$$;;' \
	-e 'h' \
	-e 's;-; ;g' \
	-e 's;[^:]*: \(.*\);\#\#\# [\1];' \
	-e 'G' \
	-e 's;\n\(.*\);(./\1);'

DEPS = $(patsubst %,'%',$(filter-out Makefile, $^))

%.md:
	ls $(DEPS) | $(TITLES) > $@.tmp
	mv $@.tmp $@

HOWTO = $(subst :,\:,$(wildcard HOWTO:*.md))
HOWTO.md: $(HOWTO) Makefile

TESTSUITE = $(subst :,\:,$(wildcard Testsuite:*.md))
Testsuite.md: $(TESTSUITE) Makefile

INTERNALS = $(subst :,\:,$(wildcard Internals:*.md))
Internals.md: $(INTERNALS) Makefile

GSOC = $(subst :,\:,$(wildcard GSoC:*.md))
GSoC.md: $(GSOC) Makefile

MEETUP = $(subst :,\:,$(wildcard Meetup:*.md))
Meetup.md: $(MEETUP) Makefile

SECURITY = $(subst :,\:,$(wildcard Security:*.md))
Security.md: $(SECURITY) Makefile

_Sidebar.asciidoc: $(MD) Makefile
	rm -f $@.tmp
	echo 'link:./IRC[IRC]' >> $@.tmp
	echo >> $@.tmp
	echo 'link:./Implemented-Standards[Implemented Standards]' >> $@.tmp
	echo >> $@.tmp
	echo 'link:./History[History]' >> $@.tmp
	echo >> $@.tmp
	echo 'link:./Support[Support]' >> $@.tmp
	echo >> $@.tmp
	for md in $(basename $(MD)) ; do \
		echo ".link:./$${md}[$${md}]" ; \
		echo '[%collapsible]' ; \
		echo '====' ; \
		sed -e 's;### \[\([^]]*\)](\(.*\));* link:\2[\1];' $${md}.md ; \
		echo '====' ; \
	done >> $@.tmp
	echo >> $@.tmp
	echo _This Sidebar was generated using make._ >> $@.tmp
	mv $@.tmp $@

# see
# https://emacs.stackexchange.com/questions/59804/compilation-mode-and-next-error-confusion
# for why check: is included with the FILE:LINE prefix (its to get
# around : confusing emacs).
.PHONY: check
check: $(MD)
	set -eu ; \
	for md in *.md ; do \
		cat -n "$${md}" \
		| sed -n -e 's; *\([0-9]*\).*](\([^)#]*\)[^)]*).*;\1 \2;p' \
		| grep -v -e http: -e https: -e git: \
		| while read line link ; do \
			case "$${link}" in \
			*.jpg|*.pdf|*.png) ;; \
			./* ) link="$${link}.md" ;; \
			esac ; \
			if test ! -r "$${link}" ; then \
				echo "check:$${md}:$${line}: $${link}" ; \
			fi ; \
		done ; \
	done
