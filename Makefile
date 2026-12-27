CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5144-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5144 demo
grafico:
	./bin/ara5144 grafico assets/grafico.svg
serve:
	./bin/ara5144 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5144 demo
	./bin/ara5144 grafico /tmp/ara5144-grafico.svg
	diff assets/grafico.svg /tmp/ara5144-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5144-bin
clean:
	rm -f bin/ara5144-bin
