#!/usr/bin/env bash
set -euo pipefail

owner="${GITHUB_OWNER:-jaffa-goncalves}"
repo="${DOTFILES_REPO:-dotfiles}"
ref="${DOTFILES_REF:-main}"
os="$(uname -s)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT

install_nix() {
    local version="${NIX_VERSION:-2.36.0}"
    local base_url="https://raw.githubusercontent.com/$owner/$repo/$ref/nix"
    local installer_url="https://releases.nixos.org/nix/nix-$version/install"

    if [[ "$os" == Linux ]]; then
        sudo apt-get update
        sudo apt-get install -y curl ca-certificates xz-utils
    fi

    curl -fsSL "$installer_url" -o "$tmp/install"
    curl -fsSL "$base_url/nix.conf" -o "$tmp/nix.conf"

    # Install Nix using the official multi-user installer.
    echo "Installing Nix $version..."

    NIX_INSTALLER_NO_CHANNEL_ADD=1 \
        sh "$tmp/install" --daemon --yes

    # Apply repository-managed Nix configuration.
    echo "Configuring Nix..."

    sudo mkdir -p /etc/nix

    sudo install -m 644 \
        "$tmp/nix.conf" \
        /etc/nix/dotfiles.conf

    if ! sudo grep -qxF 'include /etc/nix/dotfiles.conf' \
        /etc/nix/nix.conf 2>/dev/null; then
        printf '\ninclude /etc/nix/dotfiles.conf\n' \
            | sudo tee -a /etc/nix/nix.conf >/dev/null
    fi

    # Reload the Nix daemon.
    case "$os" in
        Linux)
            sudo systemctl restart nix-daemon.service
            ;;
        Darwin)
            sudo launchctl kickstart -k system/org.nixos.nix-daemon
            ;;
    esac

    export PATH="/nix/var/nix/profiles/default/bin:$PATH"
    nix --version
}

activate_macbook() {
    if [[ ! -x /opt/homebrew/bin/brew ]]; then
        curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh \
            -o "$tmp/install-brew"
        sudo -v
        NONINTERACTIVE=1 /bin/bash "$tmp/install-brew"
    fi
    /opt/homebrew/bin/brew --version

    local flake="github:$owner/$repo/$ref?dir=nix#macbook"
    sudo -H "$(command -v nix)" --extra-experimental-features 'nix-command flakes' \
        run --refresh github:nix-darwin/nix-darwin#darwin-rebuild -- \
        switch --flake "$flake"
}

case "$os" in
    Darwin)
        if [[ "$(uname -m)" != arm64 || "$(id -un)" != jaffa ]]; then
            echo "The macbook host requires an Apple Silicon Mac and the jaffa account." >&2
            exit 1
        fi
        ;;
    Linux) ;;
    *) echo "Unsupported operating system: $os" >&2; exit 1 ;;
esac

export PATH="$PATH:/nix/var/nix/profiles/default/bin:$HOME/.nix-profile/bin"
if ! command -v nix >/dev/null 2>&1; then
    install_nix
fi

if [[ "$os" == Darwin ]]; then
    activate_macbook
fi
