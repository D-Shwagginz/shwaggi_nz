.PHONY: all
all:
	shards install
	./bin/crymble-web setup
	./bin/crymble-web build ./src/shwaggi_nz.cr
#crystal build src/shwaggi_nz.cr -o $(OUTDIR)/$(EXEC) --link-flags="$(CRYMBLE)"
