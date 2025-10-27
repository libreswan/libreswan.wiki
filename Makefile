colon = :
HOWTO = $(subst :,\:,$(wildcard HOWTO:*.md))

$(info $(HOWTO))

HOWTO.md: $(HOWTO)
	ls HOWTO$(colon)*.md | \
	sed \
	-e 's/\(.*\).md/* (\1)/' \
	> $@.tmp
	mv $@.tmp $@
