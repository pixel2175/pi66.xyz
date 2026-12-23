.PHONY: all build watch release install clean

all: release

build:
	@npm run build

watch: build
	@npm run dev

release:
	@npm run tw:build
	@npm run release

install: release
	@rm -rf public && mv public-draft public

clean:
	@merodi clean
	@merodi clean --release
