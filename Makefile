.PHONY: all build watch release install clean

all: release

build:
	@npm run build

watch: build
	@npm run dev

release:
	@npm run tw:build
	@rm -rf public-draft
	@npm run release

install: release
	@rm -rf public && cp -r public-draft public

clean:
	@merodi clean
	@merodi clean --release
