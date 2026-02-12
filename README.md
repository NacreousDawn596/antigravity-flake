# Antigravity IDE — Unofficial Nix Flake 📦

Unofficial Nix flake that packages **Antigravity IDE** from the official upstream Linux tarball and installs it as a proper desktop application.

Built for NixOS and other flake users who want a reproducible, user-profile install instead of manual tarball extraction.

---

## ✨ Features

- 📦 Packages official upstream Linux build
- 👤 Installs as user app (`nix profile`)
- 🖥 Desktop launcher entry included
- 🔧 autoPatchelf for NixOS compatibility
- 🔐 libsecret / keyring support wired
- 🔁 Reproducible via flake.lock
- 🤖 CI build verification

---

## 🚀 Install

```bash
nix profile install github:NacreousDawn596/antigravity-flake --impure
````

> `--impure` is required because Antigravity is unfree software.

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

## 🔐 Linux Keyring Note (Important)

On some upstream Antigravity Linux builds, the bundled authentication module fails keyring capability checks on NixOS even when:

* gnome-keyring is running
* libsecret is available
* keyring is unlocked

You may see:

> “OS keyring is not available”

Even though it actually is.

This is an upstream binary compatibility issue, not a Nix packaging bug.

### Workaround (enabled by default in this flake)

The wrapper uses:

```
--password-store=basic
```

which stores credentials locally instead of the OS keyring to avoid login/sync failures.

---

## 🧩 Desktop Integration

The package installs:

* application launcher entry
* proper binary wrapper
* patched native modules
* runtime library paths for NixOS

Should appear automatically in:

* GNOME
* KDE
* other XDG menu desktops

---

## ⚖️ License

This repository does **not** redistribute Antigravity binaries.

It only provides a Nix build recipe that fetches from the official upstream source at build time.

Upstream license applies to the software.

---

## 🧪 CI

Every push runs:

```
nix flake check
nix build
```

to ensure the package still evaluates and builds.

---

## 🤝 Contributions

PRs welcome for:

* dependency fixes
* icon integration
* desktop metadata improvements
* multi-arch validation
* nixpkgs upstream prep

---

## ❗ Not Affiliated

This project is not affiliated with or endorsed by the Antigravity authors.
