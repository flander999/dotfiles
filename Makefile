DOTFILES := $(shell pwd)

stow-all:
	@echo "==> Stowing config modules..."
	@cd $(DOTFILES)/config && for d in */; do \
		[ "$$d" = "wallpaper/" ] && continue; \
		stow --no-folding -v -t $$HOME $$d; \
	done
	@echo "==> Stowing home modules..."
	@cd $(DOTFILES)/home && for d in */; do \
		stow --no-folding -v -t $$HOME $$d; \
	done
	@echo "==> Stowing wallpapers..."
	@cd $(DOTFILES)/config && stow --no-folding -v -t $$HOME wallpaper
	@echo "==> Done."

restow:
	@cd $(DOTFILES)/config && for d in */; do \
		stow --no-folding -v -R -t $$HOME $$d; \
	done
	@cd $(DOTFILES)/home && for d in */; do \
		stow --no-folding -v -R -t $$HOME $$d; \
	done

delete:
	@cd $(DOTFILES)/config && for d in */; do \
		stow --no-folding -v -D -t $$HOME $$d 2>/dev/null || true; \
	done
	@cd $(DOTFILES)/home && for d in */; do \
		stow --no-folding -v -D -t $$HOME $$d 2>/dev/null || true; \
	done

.PHONY: stow-all restow delete
