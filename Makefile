.PHONY: all pull update

all: update

pull:
	@printf "\033[1;34m==>\033[0m Pulling...\n"
	@git pull --rebase


update: pull
	@printf "\033[1;34m==>\033[0m Building...\n"
	@npm run release
