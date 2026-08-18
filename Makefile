.PHONY: hooks install dry-run

hooks:
	@bash setup-hooks.sh

install:
	@bash install.sh

dry-run:
	@bash install.sh --dry-run
