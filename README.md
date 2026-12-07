![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/showmethekey-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/showmethekey-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/showmethekey-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/showmethekey-debian)

<h1>
   <p align="center">
     <a href="https://showmethekey.alynx.one/"><img src="https://github.com/dariogriffo/showmethekey-debian/blob/main/showmethekey-logo.png" alt="Show Me The Key Logo" width="128" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/showmethekey-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>Show Me The Key for Debian
   </p>
</h1>
<p align="center">
 Show keys you typed on screen.
</p>

# Show Me The Key for Debian

This repository contains build scripts to produce the _unofficial_ Debian and
Ubuntu packages (.deb) for [Show Me The Key](https://github.com/AlynxZhou/showmethekey)
hosted at [deb.griffo.io](https://deb.griffo.io)

Show Me The Key displays the keys you press in a floating window, for
screencasts, streams and tutorials. It is a screenkey alternative that reads
key events through libinput instead of the display server, so it works on
every Wayland compositor as well as on X11.

**The package is `showmethekey` and the commands are `showmethekey-gtk` (the
app) and `showmethekey-cli` (its backend).** Launch "Show Me The Key" from the
application menu. Reading `/dev/input` needs root, so the app starts the
backend through `pkexec` and polkit asks for an administrator password when
you turn it on. (Upstream's polkit rule that skips the password applies to the
`wheel` group, which Debian and Ubuntu don't use, so it has no effect here.)

Currently supported distros are:
- Debian Trixie (v13), Forky (v14), Sid
- Ubuntu Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Debian Bookworm (12) and Ubuntu Jammy (22.04) are not supported: the app
needs libadwaita 1.4 or newer (its windows use `AdwToolbarView`), and they
ship 1.2 and 1.1.

Supported architectures:
- amd64 (x86_64) - All supported distributions
- arm64 (aarch64) - All supported distributions

Upstream publishes source releases only, no binaries. Each release is
compiled here with meson, natively on amd64 and arm64 runners, in Ubuntu
24.04 (the oldest supported suite), and one package per architecture is shared
by every suite (`showmethekey_<version>-<build>~griffo_<arch>.deb`). The
packaged files are exactly what upstream's `meson install` produces.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the Show Me The Key source code, see
[Show Me The Key](https://github.com/AlynxZhou/showmethekey).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-showmethekey-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-showmethekey-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/showmethekey-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y showmethekey
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/showmethekey-debian/releases) page.
2. Install it with apt, so the dependencies are pulled in.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

The build compiles natively, so build each architecture on a host of that
architecture. It needs Docker.

### Build for single architecture
```sh
./build.sh <showmethekey_version> <build_version> <architecture>
# Example: ./build.sh 1.22.0 1 amd64
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64)

## Disclaimer

- This repo is not open for issues related to Show Me The Key. This repo is only for _unofficial_ Debian packaging.
