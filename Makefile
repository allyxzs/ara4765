CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4765-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4765 demo
grafico:
	./bin/ara4765 grafico assets/grafico.svg
serve:
	./bin/ara4765 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4765 demo
	./bin/ara4765 grafico /tmp/ara4765-grafico.svg
	diff assets/grafico.svg /tmp/ara4765-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4765-bin
clean:
	rm -f bin/ara4765-bin
