SECTIONS += IRC
SECTIONS += Implemented-Standards
SECTIONS += History
SECTIONS += Support
SECTIONS += HOWTO
SECTIONS += Testsuite
SECTIONS += Internals
SECTIONS += GSoC
SECTIONS += Meetup
SECTIONS += Security

.PHONY: default
default: _Sidebar.asciidoc

.PHONY: all

all: _Sidebar.asciidoc

.PHONY: clean
clean:
	rm -f *.tmp

ASCIIDOC_TITLE = sed \
	-e '\# save LINK to hold space' \
	-e 's;.md$$;;' \
	-e 'h' \
	-e '\# build TITLE' \
	-e 's;-; ;g' \
	-e 's;[^:]*: ;;' \
	-e '\# switch-concat forming LINK NL TITLE' \
	-e 'x' \
	-e 'G' \
	-e 's;\([^\n]*\)\n\(.*\);* link:./\1[\2];'

SUBSECTIONS = $(subst :,\:,$(wildcard $(patsubst %,%:*.md, $(SECTIONS))))

_Sidebar.asciidoc: $(SUBSECTIONS) $(wildcard $(addsuffix .md, $(SECTIONS))) Makefile
	set -xeu ; \
	for section in $(SECTIONS) ; do \
		if test -r "$${section}.md" ; then \
			echo ".link:./$$(echo $${section} | tr - ' ')[$${section}]" ; \
		else \
			echo ".$$(echo $${section} | tr - ' ')" ; \
		fi ; \
		regex="$${section}:*.md" ; \
		subsections=$$(echo $${regex}) ; \
		if test "$${subsections}" != "$${regex}" ; then \
			echo '[%collapsible]' ; \
			echo '====' ; \
			for subsection in $${section}:*.md ; do \
				echo "$${subsection}" | $(ASCIIDOC_TITLE) ; \
			done ; \
			echo '====' ; \
		fi ; \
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
