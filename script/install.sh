#!/usr/bin/env sh
set -eu

# Medusa AI — local install helper for tarballs built from this repo (`script/bundle-linux`).
# Set ZED_BUNDLE_PATH to the path of `medusa-linux-<arch>.tar.gz` from your build output.
# Upstream Zed’s curl-based installer targets zed.dev; this fork does not download binaries by default.

main() {
    platform="$(uname -s)"
    arch="$(uname -m)"
    channel="${ZED_CHANNEL:-stable}"
    if [ -n "${TMPDIR:-}" ] && [ -d "${TMPDIR}" ]; then
        temp="$(mktemp -d "$TMPDIR/medusa-XXXXXX")"
    else
        temp="$(mktemp -d "/tmp/medusa-XXXXXX")"
    fi

    if [ "$platform" = "Darwin" ]; then
        platform="macos"
    elif [ "$platform" = "Linux" ]; then
        platform="linux"
    else
        echo "Unsupported platform $platform"
        exit 1
    fi

    case "$platform-$arch" in
        macos-arm64* | linux-arm64* | linux-armhf | linux-aarch64)
            arch="aarch64"
            ;;
        macos-x86* | linux-x86* | linux-i686*)
            arch="x86_64"
            ;;
        *)
            echo "Unsupported platform or architecture"
            exit 1
            ;;
    esac

    "$platform" "$@"

    if [ "$(command -v medusa 2>/dev/null || true)" = "$HOME/.local/bin/medusa" ]; then
        echo "Medusa AI has been installed. Run with 'medusa'"
    else
        echo "To run Medusa from your terminal, add ~/.local/bin to your PATH"
        echo "Run:"

        case "$SHELL" in
            *zsh)
                echo "   echo 'export PATH=\$HOME/.local/bin:\$PATH' >> ~/.zshrc"
                echo "   source ~/.zshrc"
                ;;
            *fish)
                echo "   fish_add_path -U $HOME/.local/bin"
                ;;
            *)
                echo "   echo 'export PATH=\$HOME/.local/bin:\$PATH' >> ~/.bashrc"
                echo "   source ~/.bashrc"
                ;;
        esac

        echo "To run Medusa now: ~/.local/bin/medusa"
    fi
}

linux() {
    if [ -z "${ZED_BUNDLE_PATH:-}" ]; then
        echo "Medusa: set ZED_BUNDLE_PATH to a medusa-linux-${arch}.tar.gz produced by this repository (see docs/src/development/linux.md and script/bundle-linux)."
        exit 1
    fi

    suffix=""
    if [ "$channel" != "stable" ]; then
        suffix="-$channel"
    fi

    appid=""
    case "$channel" in
      stable)
        appid="ai.medusa.Medusa"
        ;;
      nightly)
        appid="ai.medusa.Medusa-Nightly"
        ;;
      preview)
        appid="ai.medusa.Medusa-Preview"
        ;;
      dev)
        appid="ai.medusa.Medusa-Dev"
        ;;
      *)
        echo "Unknown release channel: ${channel}. Using stable app ID."
        appid="ai.medusa.Medusa"
        ;;
    esac

    cp "$ZED_BUNDLE_PATH" "$temp/medusa-linux-$arch.tar.gz"

    rm -rf "$HOME/.local/medusa$suffix.app"
    mkdir -p "$HOME/.local/medusa$suffix.app"
    tar -xzf "$temp/medusa-linux-$arch.tar.gz" -C "$HOME/.local/"

    mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"

    if [ -f "$HOME/.local/medusa$suffix.app/bin/medusa" ]; then
        ln -sf "$HOME/.local/medusa$suffix.app/bin/medusa" "$HOME/.local/bin/medusa"
    else
        echo "Expected $HOME/.local/medusa$suffix.app/bin/medusa after extracting tarball."
        exit 1
    fi

    desktop_file_path="$HOME/.local/share/applications/${appid}.desktop"
    src_dir="$HOME/.local/medusa$suffix.app/share/applications"
    if [ -f "$src_dir/${appid}.desktop" ]; then
        cp "$src_dir/${appid}.desktop" "${desktop_file_path}"
    else
        echo "Missing desktop file at $src_dir/${appid}.desktop"
        exit 1
    fi
    sed -i "s|Icon=medusa|Icon=$HOME/.local/medusa$suffix.app/share/icons/hicolor/512x512/apps/medusa.png|g" "${desktop_file_path}"
    sed -i "s|Exec=medusa|Exec=$HOME/.local/medusa$suffix.app/bin/medusa|g" "${desktop_file_path}"
}

macos() {
    echo "Medusa: install the built .app from your bundle, then run:"
    echo "  ln -sf \"/Applications/Medusa AI.app/Contents/MacOS/medusa-cli\" \"\$HOME/.local/bin/medusa\""
    exit 1
}

main "$@"
