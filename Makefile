ALL: docs
.PHONY: docs

docs:
	rm -rf src
	git clone https://github.com/Chialab/dna src
	./node_modules/.bin/jsdoc -c conf.json