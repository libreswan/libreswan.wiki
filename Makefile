colon = :
HOWTO = $(subst :,\:,$(wildcard HOWTO:*.md))

$(info $(HOWTO))

HOWTO.md: $(HOWTO) Makefile
	ls HOWTO:*.md | \
	sed \
	-e 's;.md$$;;' \
	-e 'h' \
	-e 's;-; ;g' \
	-e 's;HOWTO: \(.*\);* [\1];' \
	-e 'G' \
	-e 's;\n\(.*\);(./\1);' \
	> $@.tmp
	mv $@.tmp $@
