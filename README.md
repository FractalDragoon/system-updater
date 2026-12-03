# System Updater

A lightweight Bash script that automates system package updates, cleanup, and firmware checks across multiple package managers on Debian- and Ubuntu-based Linux distributions.

## What It Does

Running `system-updater.sh` executes the following steps sequentially with fail-fast error handling (`set -e`):

1. **APT Packages & Cleanup** — Updates package lists (`apt update`), performs a full upgrade (`apt full-upgrade -y`), removes unused dependencies (`apt autoremove -y`), and clears the local package cache (`apt clean`).
2. **Snap Packages** *(conditional)* — Refreshes installed snaps (`snap refresh`) if `snap` is available.
3. **Flatpak Packages & Cleanup** *(conditional)* — Updates installed Flatpaks (`flatpak update -y`) and removes unused runtimes (`flatpak uninstall --unused -y`) if `flatpak` is available.
4. **Firmware Updates** *(conditional)* — Refreshes metadata and applies available firmware updates via `fwupdmgr` if installed. Non-zero exit codes from `fwupdmgr` (such as no updates available) are handled gracefully without aborting the script.
5. **Unattended Upgrades** — Ensures the `unattended-upgrades` package is installed.

## Prerequisites

- A Debian- or Ubuntu-based Linux distribution
- Bash
- `sudo` privileges

## Usage

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/system-updater.git
   cd SystemUpdater
   ```

2. Ensure the script is executable:
   ```bash
   chmod +x system-updater.sh
   ```

3. Run the updater:
   ```bash
   ./system-updater.sh
   ```

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
