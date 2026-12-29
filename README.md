<p align="center">
  <img src="https://raw.githubusercontent.com/ChoutesOS/.profile/main/assets/banner.png" alt="ChoutesOS" width="100%">
</p>

<p align="center">
  <a href="https://choutes.com">Website</a> &nbsp;&middot;&nbsp;
  <a href="https://choutes.com/download.html">Download</a> &nbsp;&middot;&nbsp;
  <a href="https://help.choutes.com">Help Center</a> &nbsp;&middot;&nbsp;
  <a href="https://blog.choutes.com">News</a> &nbsp;&middot;&nbsp;
  <a href="https://discord.gg/nYdsKv7Fra">Discord</a> &nbsp;&middot;&nbsp;
  <a href="https://www.youtube.com/@ChoutesOS">YouTube</a> &nbsp;&middot;&nbsp;
  <a href="https://www.facebook.com/ChoutesOS">Facebook</a> &nbsp;&middot;&nbsp;
  <a href="https://www.tiktok.com/@choutesproject">TikTok</a> &nbsp;&middot;&nbsp;
  <a href="https://choutes.com/donate.html">Donate</a>
</p>

# ChoutesOS installer

Everything between the USB stick and the first desktop: the setup that starts when the stick boots (language, keyboard, install or try), the installer pages (network, disk, account, progress, done), the scripts the installation runs, and the welcome shown after the first sign-in. The installer is built on [Calamares](https://calamares.io) with ChoutesOS's own pages and look. It installs GRUB as the boot loader on both UEFI and BIOS computers.

## Layout

| Path | Contents |
| --- | --- |
| `etc/calamares/` | The installer settings and the ChoutesOS branding |
| `qml/`, `app/` | The setup and welcome screens |
| `usr/` | Scripts and installer modules of the live system |
| `calamares/` | The installer configuration the current image uses, packaged as `choutes-calamares-config` |
| `po/` | Translations |
| `tests/` | The tests |

## Build and test

```
cmake -S . -B out && cmake --build out && ctest --test-dir out --output-on-failure
```

To build the packages: `cd packaging && makepkg -s`. `VERSION` holds the release (2026.12.25), and `packaging/PKGBUILD` checks that the two match.

## Translations

Setup (`etc/calamares/branding/choutes/strings.js`) and the first-run welcome (`app/firstrun/qml/words.js`) keep their words in JavaScript dictionaries. For translators they are exported as gettext catalogues, one folder per language (`de es fr hu it pt_BR ru uk`):

- `po/<lang>/choutes-setup.po`: the Setup pages
- `po/<lang>/choutes-first-run.po`: the first-run welcome

Each message has `msgctxt` = `<dictionary>:<key>` and the English text as `msgid`. An empty `msgstr` means "not translated yet", and the screen then shows English. Translate the `msgstr`, then run from the top folder of the repository:

```
tools/po-sync.py import    # catalogues -> JavaScript
tools/po-sync.py export    # JavaScript -> catalogues (after adding keys)
```

`import` writes only `msgstr` entries that are filled in and changed. Hungarian, and Russian in Setup, are not carried by the JavaScript yet: their catalogues are ready, but the language must be registered (languages list and tests) before its words can be imported. `tests/test_po_catalogues.py` fails when a catalogue is out of step with the JavaScript.

## Help and bug reports

Ask on the [ChoutesOS Discord server](https://discord.gg/nYdsKv7Fra) or open an issue in this repository. To report a security problem, follow the [security policy](https://github.com/ChoutesOS/.profile/blob/main/SECURITY.md). You can also write to me at [admin@choutes.com](mailto:admin@choutes.com).

## License

GPL-3.0-or-later ([LICENSE](LICENSE)); artwork CC BY-SA 4.0. This tree is adapted from open-source work, credited in [CREDITS.md](CREDITS.md).

---

<sub>ChoutesOS is developed by Wafiq (Choutes Project) in Malaysia. The ChoutesOS name, logo and artwork are not covered by the license of this repository.</sub>
