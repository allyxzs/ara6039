CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6039-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6039 demo
grafico:
	./bin/ara6039 grafico assets/grafico.svg
serve:
	./bin/ara6039 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6039 demo
	./bin/ara6039 grafico /tmp/ara6039-grafico.svg
	diff assets/grafico.svg /tmp/ara6039-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6039-bin
clean:
	rm -f bin/ara6039-bin
