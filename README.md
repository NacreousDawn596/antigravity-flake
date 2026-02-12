# Antigravity IDE — Nix Flake Package

Unofficial Nix flake that packages **Antigravity IDE** from the upstream Linux tarball and installs it as a proper desktop application.

It integrates with:

- GNOME / KDE launchers
- nix profile installs
- flake-based workflows
- reproducible builds

No binary redistribution — the flake fetches directly from the official upstream release.

---

## ✨ Features

- 📦 Upstream tarball packaging
- 🧠 autoPatchelf dependency fixing
- 🖥 Desktop entry included
- 👤 User profile install
- 🔁 Reproducible via flake lock
- 🧩 Electron dependencies handled
- 🐧 Linux (x86_64 + aarch64 ready)

---

## 🚀 Install

```bash
nix profile install github:NacreousDawn596/antigravity-flake
````

---

## ▶️ Run

```bash
antigravity
```

or

```bash
nix run github:NacreousDawn596/antigravity-flake
```

---

## ⚠️ License Note

This repository does **not** redistribute Antigravity binaries.
It only provides a Nix build recipe that fetches from the official source.

Upstream license applies to the software itself.

---

## 🤝 Contributing

PRs welcome for:

* dependency fixes
* desktop integration improvements
* multi-arch validation
* nixpkgs upstreaming prep

---

## 🧪 CI Status

Build is automatically verified on every push via GitHub Actions.

