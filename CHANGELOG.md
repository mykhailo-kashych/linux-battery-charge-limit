# Changelog

All notable changes to this project are written in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/).

## [1.0.0] - 2026-12-28

### Added

- Script that finds the battery by itself and sets the charge limit.
- systemd service that sets the limit at every boot.
- Config file `/etc/default/battery-charge-limit`, with validation of the value.
- `install.sh` and `uninstall.sh` scripts.
- README with the problem, the solution, install steps and security notes.
- MIT license.

[1.0.0]: https://github.com/mykhailo-kashych/linux-battery-charge-limit/releases/tag/v1.0.0
