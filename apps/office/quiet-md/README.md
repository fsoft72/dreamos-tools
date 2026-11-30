# Quiet.md

Blazing-fast native notes app and rich-text editor, built with Rust and GPUI. Local-first and beautifully designed.

![Quiet.md](screenshot.png)

## Notes

- The release publishes no deb: the latest `x86_64` AppImage is downloaded from GitHub Releases, verified with the release `SHA256SUMS` and unpacked into `/opt/quiet-md` (no FUSE needed).
- A `quiet-md` command and an application menu entry are created.
- A Vulkan driver is needed (`mesa-vulkan-drivers` is installed).
- The app cannot update itself in `/opt`: re-run **Install** to get the latest version.
- License: MIT.

More information on [the GitHub page](https://github.com/s1dashu/quiet-md).
