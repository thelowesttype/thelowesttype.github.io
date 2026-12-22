# Use the same Zola version as the deploy workflow.
ZOLA_BIN ?= /snap/zola/current/bin/zola
ZOLA = docker run --rm -v "$(CURDIR):/site" -w /site -v "$(ZOLA_BIN):/bin/zola:ro"

.PHONY: build check serve
build:
	$(ZOLA) --network=none python:3.11 zola build

check:
	$(ZOLA) --network=none python:3.11 zola check --skip-external-links

serve:
	$(ZOLA) -p 127.0.0.1:1111:1111 python:3.11 zola serve -i 0.0.0.0 -u 127.0.0.1 -o /tmp/preview --force
