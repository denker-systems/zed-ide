# Medusa AI

**Medusa AI** is a fork of [Zed](https://github.com/zed-industries/zed) — a high-performance code editor built in Rust (GPUI, Tree-sitter, collaboration and AI features inherited from upstream).

Upstream home: [zed.dev](https://zed.dev) · This fork: [github.com/denker-systems/zed-ide](https://github.com/denker-systems/zed-ide)

---

## Installation

Build from source for your platform (see [Developing Zed](https://github.com/zed-industries/zed) docs in upstream — paths and binary names here use **Medusa** / `medusa` / `medusa-cli`).

---

## Developing Medusa

- [Building Zed for macOS](./docs/src/development/macos.md) (same steps; main binary is `medusa`, CLI is `medusa-cli`)
- [Building Zed for Linux](./docs/src/development/linux.md)
- [Building Zed for Windows](./docs/src/development/windows.md)

Example (debug):

```sh
cargo run -p zed --bin medusa
cargo run -p cli --bin medusa-cli
```

---

## Contributing

This tree started from Zed. Upstream contribution rules live in [CONTRIBUTING.md](./CONTRIBUTING.md) for reference; **your fork’s policies are yours to define**.

---

## Licensing and compliance

Zed is distributed under multiple licenses (see `LICENSE-AGPL`, `LICENSE-APACHE`, `LICENSE-GPL` in the repository root). **If you distribute binaries**, ensure you meet the obligations of those licenses (AGPL may require offering corresponding source for networked use — consult qualified counsel).

Third-party license notices are generated for CI (see upstream notes in the original README regarding `cargo-about` and `script/licenses/zed-licenses.toml`).

---

## Trademark note

“Zed” and related marks belong to Zed Industries. This fork is an independent project named **Medusa AI** and is not endorsed by Zed Industries.

## App icons

The PNG/ICO files under `crates/zed/resources/` are still the upstream Zed artwork. Replace `app-icon*.png` / `.ico` with your own Medusa branding when you have final assets.
