# CrossDesk + SwitchResX recovery notes

This repository records a reproducible setup for using CrossDesk on macOS with a 2560×1600 display mode at 60 Hz.

## Current verified setup

- macOS host architecture: Apple Silicon
- CrossDesk: `v1.7.13-20261217`
- SwitchResX: `4.15.0`
- Display name: `UGREEN`
- Target mode: `2560×1600 @ 60 Hz`
- Custom timing: CVT-RB style timing created by SwitchResX

## Official sources

- CrossDesk: https://crossdesk.app/
- SwitchResX: https://www.madrau.com/download/index.html

## Recovery steps

1. Install CrossDesk from its official macOS source.
2. Install SwitchResX from its official macOS source.
3. Open SwitchResX and recreate the custom mode using `config/display-profile.json`.
4. Select `2560×1600 @ 60 Hz` in macOS display settings.
5. Run `scripts/check_environment.sh`.
6. Start CrossDesk and verify smooth scrolling and stable frame delivery.

This public repository contains configuration notes and checksums only. It does not contain application binaries, license keys, passwords, or private network addresses.
