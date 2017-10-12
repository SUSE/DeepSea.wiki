
MANDIR=../DeepSea/man
PAGES= "man/deepsea.1.html \
				man/deepsea.7.html \
				man/deepsea-commands.7.html \
				man/deepsea-minions.7.html \
				man/deepsea-monitor.1.html \
				man/deepsea-policy.cfg.5.html \
				man/deepsea-stage.1.html \
				man/deepsea-stage-dry-run.1.html \
				man/deepsea-stage-run.1.html \
				man/deepsea-stages.7.html"

all: man/deepsea.1.html man/deepsea.7.html man/deepsea-commands.7.html man/deepsea-minions.7.html man/deepsea-monitor.1.html man/deepsea-policy.cfg.5.html man/deepsea-stage.1.html man/deepsea-stage-dry-run.1.html man/deepsea-stage-run.1.html man/deepsea-stages.7.html

man/%.html: $(MANDIR)/%
	mkdir -p man
	- groff -man -T html $^ > $@
