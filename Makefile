CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3244-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3244 demo
grafico:
	./bin/ara3244 grafico assets/grafico.svg
serve:
	./bin/ara3244 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3244 demo
	./bin/ara3244 grafico /tmp/ara3244-grafico.svg
	diff assets/grafico.svg /tmp/ara3244-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3244-bin
clean:
	rm -f bin/ara3244-bin
