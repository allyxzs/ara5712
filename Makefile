CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5712-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5712 demo
grafico:
	./bin/ara5712 grafico assets/grafico.svg
serve:
	./bin/ara5712 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5712 demo
	./bin/ara5712 grafico /tmp/ara5712-grafico.svg
	diff assets/grafico.svg /tmp/ara5712-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5712-bin
clean:
	rm -f bin/ara5712-bin
