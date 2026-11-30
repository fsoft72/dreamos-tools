# FlashTester

Tests USB sticks, SD cards and disks for fake capacity, data loss and speed: h2testw plus a quick capacity probe, raw mode and reports.

![FlashTester](screenshot.png)

## Notes

- Installed from the latest static `x86_64` build on GitHub Releases, verified with the SHA256 checksums published with the release, into `/opt/flashtester`.
- A `flashtester` command and an application menu entry (GUI) are created.
- Raw-mode tests and the free-space probe need root: the GUI offers to restart as root through `pkexec`.
- The app cannot update itself in `/opt`: re-run **Install** to get the latest version.
- License: MIT.

More information on [the GitHub page](https://github.com/Dissimilis/FlashTester).
