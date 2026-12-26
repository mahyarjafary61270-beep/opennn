# Phoenix VPN — Flutter app (Windows x64)

The Windows desktop UI of **Phoenix VPN**, built with Flutter. It holds no VPN
logic: the app is a client of the Go core's loopback dashboard API
(`core/doc/DASHBOARD.md`), authorized by the `X-Local-Token` header from
`local-api.token` in the data folder.

## Desktop model (Windows)

- The app starts the core as a child process: `core\phoenix-vpn-core.exe -app -data-dir <data>`
  (the `core` folder sits beside `phoenix-vpn.exe`), and stops it on quit
  (`POST /api/app/exit`, then closing its stdin). The core also exits when its
  stdin closes, so it never outlives the app, even after a crash.
- One copy per data folder: launching the app again brings the running window
  up, also from the tray (a named mutex and a broadcast message in
  `windows/runner/main.cpp`).
- The close button asks whether to minimize to the tray or quit, with
  "Remember my choice"; Settings changes the choice later.
- Start with Windows (Settings → General) is on by default: the app writes the
  current user's Run key to start itself with `--autostart`, which keeps the
  window in the tray. Copies started with `--data-dir` leave the Run key alone.
- The tray icon and the close button are native code in
  `windows/runner/desktop_bridge.cpp` (method channel `app/desktop`), so the
  app needs no plugins for them.
- App preferences (language, theme, close button) live in `<data>/app-settings.json`.

The data folder (accounts, settings, logs) is `user-data` next to the app (not
`data`, which holds Flutter's own files). The installer puts the app by default
in `%LOCALAPPDATA%\Programs\Phoenix VPN`.

## Theme and branding

- `lib/ui/phoenix_theme.dart` defines the **Obsidian & Gold** palette
  (`PhoenixColors`), the app-wide `phoenixTheme`, the `PhoenixBackdrop` ambient
  background, and the maker credit (`phoenixCredit = 'ساخته شده توسط مهیار'`).
- Dark mode: obsidian/navy surfaces with gold, amber, ember and teal accents.
- Light mode: warm ivory surfaces with the same gold identity.
- The home page palette lives in `lib/ui/overview_page.dart` (`_HomePalette`).
- `assets/logo.png` and `windows/runner/resources/app_icon.ico` carry the
  Phoenix emblem; `tool/phoenix.ico` is the source icon in the repository root
  (`phoenix.ico`).

## Localization

- ARB files: `lib/l10n/app_en.arb`, `lib/l10n/app_fa.arb`, and the other
  languages; generated localizations are produced by `flutter gen-l10n`
  (`l10n.yaml`) during `flutter pub get` / builds.
- Inter is bundled for English and Vazirmatn for Persian and Arabic.

## Development

Run the app against a fake core (no real accounts or network needed):

```powershell
dart run tool/fake_core.dart <data-dir> [port]
flutter run -d windows --dart-entrypoint-args=--data-dir=<data-dir>
```

Checks:

```powershell
flutter analyze
flutter test
```

Build the full Windows release (app + Go core + TUN service + portable ZIP +
Setup) from the repository root:

```powershell
pwsh ./scripts/build-windows.ps1
```

Outputs land in `dist/`: `Phoenix-VPN-<version>-Windows-x64.zip`,
`Phoenix-VPN-<version>-Windows-Setup-x64.exe`, and the runnable folder
`Phoenix-VPN-<version>/`.

## Icons and assets

- `assets/brand/phoenix.ico` (copied to `windows/runner/resources/app_icon.ico`)
  is the app icon; `assets/logo.png` is the in-app emblem shown by `AppLogo`.
- `assets/tray/` holds the connection-state tray icons used by the native
  runner; `assets/brand/cloudflare.svg` is Cloudflare's mark for WARP.
- The core's own executable icon is `core/internal/desktop/appicon.ico`
  (generated into Windows resources by `go generate` during the build).
