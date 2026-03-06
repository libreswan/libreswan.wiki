SECTIONS += FAQ
SECTIONS += HOWTO
SECTIONS += GSoC-Contributor-Guidance
SECTIONS += GSoC-2026-Code-Project-Ideas
SECTIONS += Completed-Projects
SECTIONS += GSoC-Contributor-Guidance-pre-2026-AI
# SECTIONS += GSoD-Documentation-Project-Ideas
SECTIONS += IRC
SECTIONS += History
SECTIONS += Testing
SECTIONS += KVM-Test-Framework
SECTIONS += Hacking
SECTIONS += Internals
SECTIONS += Security
SECTIONS += Meetup
SECTIONS += Support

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
		regex="$${section}:*.md" ; \
		subsections=$$(echo $${regex}) ; \
		title=$$(echo "$${section}" | tr - ' ') ; \
		if test "$${subsections}" == "$${regex}" ; then \
			echo "link:./$${section}[$${title}]" ; \
		elif test -r "$${section}.md" ; then \
			echo ".link:./$${section}[$${title}]" ; \
		else \
			echo ".$${title}" ; \
		fi ; \
		if test "$${subsections}" != "$${regex}" ; then \
			echo '[%collapsible]' ; \
			echo '====' ; \
			ls $${section}:*.md \
			| sed -e 's/.md$$//' \
			| sort \
			| while read subsection ; do \
				echo "$${subsection}" | $(ASCIIDOC_TITLE) ; \
			done ; \
			echo '====' ; \
		fi ; \
		echo ; \
	done >> $@.tmp
	echo '_This Sidebar was generated using `make`._' >> $@.tmp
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
