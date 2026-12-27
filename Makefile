CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5673-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5673 demo
grafico:
	./bin/ara5673 grafico assets/grafico.svg
serve:
	./bin/ara5673 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5673 demo
	./bin/ara5673 grafico /tmp/ara5673-grafico.svg
	diff assets/grafico.svg /tmp/ara5673-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5673-bin
clean:
	rm -f bin/ara5673-bin
