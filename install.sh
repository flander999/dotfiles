#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
PACMAN_CONF="/etc/pacman.conf"

# ── helpers ──────────────────────────────────────────────────────

step() { echo -e "\n\033[1;36m==>\033[0m \033[1m$*\033[0m"; }
info() { echo -e "    $*"; }
error() { echo -e "\033[1;31merror:\033[0m $*" >&2; exit 1; }

confirm() {
	local prompt="${1:-Continue?} [y/N] "
	read -r -p "$prompt" REPLY
	[[ "$REPLY" =~ ^[Yy]$ ]] || return 1
}

require_root() {
	[[ $EUID -eq 0 ]] && return
	command -v sudo &>/dev/null || error "sudo not found; run as root or install sudo first"
	sudo -v || error "sudo authentication failed"
}

# ── step 1: pacman basics ─────────────────────────────────────────

step "Updating system..."
require_root
sudo pacman -Sy --noconfirm --needed archlinux-keyring
sudo pacman -Syu --noconfirm

step "Installing core build tools..."
sudo pacman -S --noconfirm --needed base-devel git stow curl wget unzip

# ── step 2: configure pacman.conf ─────────────────────────────────

step "Configuring pacman sources..."

if ! grep -q '^ParallelDownloads' "$PACMAN_CONF"; then
	info "Enabling ParallelDownloads = 5..."
	sudo sed -i '/^#ParallelDownloads/s/^#//' "$PACMAN_CONF"
	# fallback: append if the line wasn't commented
	grep -q '^ParallelDownloads' "$PACMAN_CONF" || echo 'ParallelDownloads = 5' | sudo tee -a "$PACMAN_CONF" >/dev/null
fi

if ! grep -q '^\[archlinuxcn\]' "$PACMAN_CONF"; then
	info "Adding [archlinuxcn] repository..."
	sudo tee -a "$PACMAN_CONF" >/dev/null <<'EOF'

[archlinuxcn]
SigLevel = Optional TrustedOnly
Server = https://mirrors.tuna.tsinghua.edu.cn/archlinuxcn/$arch
Server = https://mirrors.ustc.edu.cn/archlinuxcn/$arch
Server = https://mirrors.aliyun.com/archlinuxcn/$arch
EOF
	sudo pacman -Sy --noconfirm
fi

# ── step 3: install yay ───────────────────────────────────────────

step "Installing yay (AUR helper)..."

if command -v yay &>/dev/null; then
	info "yay already installed: $(yay --version | head -1)"
else
	info "Building yay from AUR..."
	build_dir="$(mktemp -d)"
	trap 'rm -rf "$build_dir"' EXIT
	git clone --depth 1 https://aur.archlinux.org/yay.git "$build_dir"
	cd "$build_dir"
	makepkg -si --noconfirm
	cd "$DOTFILES"
	info "yay installed."
fi

# ── step 4: archlinuxcn keyring ───────────────────────────────────

step "Installing archlinuxcn-keyring..."
sudo pacman -S --noconfirm --needed archlinuxcn-keyring

# ── step 5: install packages ──────────────────────────────────────

step "Installing official packages..."
sudo pacman -S --noconfirm --needed - < "$DOTFILES/pkgs/official.txt"

step "Installing archlinuxcn packages..."
sudo pacman -S --noconfirm --needed - < "$DOTFILES/pkgs/archlinuxcn.txt"

step "Installing AUR packages..."
yay -S --noconfirm --needed - < "$DOTFILES/pkgs/aur.txt"

# ── step 6: git config ────────────────────────────────────────────

step "Configuring git..."

if git config --global user.name &>/dev/null && \
   git config --global user.email &>/dev/null; then
	info "git user already configured: $(git config --global user.name) <$(git config --global user.email)>"
else
	read -r -p "  Git user name: " GIT_NAME
	read -r -p "  Git user email: " GIT_EMAIL
	git config --global user.name "$GIT_NAME"
	git config --global user.email "$GIT_EMAIL"
	info "git configured: $GIT_NAME <$GIT_EMAIL>"
fi

# ── step 7: shell setup (zsh) ─────────────────────────────────

step "Setting up zsh..."

if [[ "$SHELL" != */zsh ]]; then
	info "Changing default shell to zsh..."
	chsh -s /usr/bin/zsh
fi

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
	info "Installing oh-my-zsh..."
	RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [[ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]]; then
	info "Installing powerlevel10k..."
	git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
fi

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
	info "Installing zsh-autosuggestions..."
	git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
	info "Installing zsh-syntax-highlighting..."
	git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# ── step 8: stow dotfiles ─────────────────────────────────────────

step "Deploying dotfiles with stow..."

deploy_stow() {
	local src_dir="$1"
	cd "$src_dir"
	for d in */; do
		d="${d%/}"
		if [[ -d "$d" ]]; then
			info "stow: $d"
			# backup existing files that would conflict with stow
			while IFS= read -r -d '' file; do
				local rel="${file#$d/}"
				local target="$HOME/$rel"
				if [[ -f "$target" && ! -L "$target" ]]; then
					local bak="${target}.bak"
					local n=1
					while [[ -f "$bak" ]]; do bak="${target}.bak${n}"; ((n++)); done
					info "  backing up: $target → $bak"
					mv "$target" "$bak"
				fi
			done < <(find "$d" -type f -print0)
			stow --no-folding -t "$HOME" "$d"
		fi
	done
	cd "$DOTFILES"
}

deploy_stow "$DOTFILES/config"
deploy_stow "$DOTFILES/home"

# ── step 9: systemd user services ────────────────────────────────

step "Enabling systemd user services..."
systemctl --user enable --now pipewire-pulse.socket wireplumber.service 2>/dev/null || true
systemctl --user enable --now pipewire.socket pipewire.service 2>/dev/null || true

# ── step 9.5: display manager (sddm) ─────────────────────────────

step "Enabling display manager (sddm)..."
if command -v sddm &>/dev/null; then
    sudo systemctl enable sddm.service
    info "sddm enabled (graphical login on boot)."
else
    info "sddm not found; skipping."
fi

# ── step 10: v2raya service ──────────────────────────────────────

step "Enabling v2raya service..."
if command -v v2raya &>/dev/null; then
	sudo systemctl enable --now v2raya.service
	info "v2raya enabled. Web UI: http://127.0.0.1:2017"
	info "Manual step: import server subscription + RoutingA rules (see README)"
else
	info "v2raya not found; skipping."
fi


# ── step 11: rootless podman ────────────────────────────────────────

step "Setting up rootless podman..."

if ! grep -q "^$USER:" /etc/subuid 2>/dev/null; then
	info "Configuring subuid/subgid for rootless containers..."
	require_root
	sudo usermod --add-subuids 100000-165535 --add-subgids 100000-165535 "$USER"
fi

if command -v podman &>/dev/null; then
	info "Verifying podman..."
	podman system migrate 2>/dev/null || true
	podman info &>/dev/null && info "podman rootless: OK" || info "podman: run 'podman system migrate' after reboot"
fi

# ── step 12: distrobox provisioning ─────────────────────────────────

step "Setting up distrobox ubuntu-build..."

if command -v distrobox &>/dev/null && command -v podman &>/dev/null; then
	if ! distrobox list 2>/dev/null | grep -q ubuntu-build; then
		info "Creating ubuntu-build container (ubuntu:22.04)..."
		distrobox create --name ubuntu-build --image ubuntu:22.04 --yes
		info "Installing build tools inside container..."
		distrobox enter ubuntu-build -- sudo apt update -qq
		distrobox enter ubuntu-build -- sudo apt install -y -qq \
			build-essential cmake git curl pkg-config
		info "ubuntu-build container ready."
	else
		info "ubuntu-build container already exists."
	fi
else
	info "distrobox or podman not found; skipping container setup."
fi

# ── step 13: post-install ─────────────────────────────────────────
step "Post-install tasks..."

info "Refreshing font cache..."
fc-cache -fv 2>/dev/null || true

if command -v nvim &>/dev/null; then
	info "Installing neovim plugins..."
	nvim --headless "+Lazy! sync" +qa 2>/dev/null || true
fi

# ── done ──────────────────────────────────────────────────────────

cat <<EOF

\033[1;32m========================================\033[0m
\033[1;32m  Dotfiles installation complete!\033[0m
\033[1;32m========================================\033[0m

  Next steps:
    1. Log out and log back in (or reboot)
    2. Tweak monitor config: ~/.config/hypr/hyprland.conf
       Run \033[1mhyprctl monitors\033[0m to list outputs
    3. Download WeChat AppImage to ~/Downloads/
    4. Restore SSH keys: ~/.ssh/
    5. Configure v2raya proxy: import server subscription + RoutingA rules (see README)
    6. Start Hyprland: \033[1mHyprland\033[0m
EOF
