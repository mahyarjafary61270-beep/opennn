# Browser sign-in (Windows)

Mozilla's sign-in servers sometimes refuse sign-ins that do not come from a
real browser (security checks or CAPTCHAs). The Phoenix VPN Windows app has a
built-in way around this: **sign in with the browser**, where the account is
added on Mozilla's own sign-in page inside the app. Accounts created with
Google or Apple sign-in (no password) also need this method.

## 1. Sign in inside the app

1. Install **Phoenix VPN** for Windows from the
   [latest release](https://github.com/mahyarjafary61270-beep/opennn/releases/latest).
2. Open **Accounts** and change **Sign-in method** from the default,
   **Sign in directly**, to **Sign in with the browser**.
3. Press **Add account** and finish signing in on Mozilla's page. Any
   verification code or CAPTCHA is handled right there.

## 2. Move the account to another copy or keep a backup

In the app, open **Accounts**, press **⋮** beside **Add account**, and choose
**Save a backup**. The file is a zip of the app's data folder: accounts and
settings (without logs and routing lists). Keep it private — whoever has the
file can use the signed-in accounts.

To restore it on another Windows copy, choose **Accounts → ⋮ → Import a
backup** and pick the file. An account already present takes the file's
sign-in; the device keeps its own settings.

## Data folder on Windows

| Install type | Data folder |
| --- | --- |
| Installed (default) | `%LOCALAPPDATA%\Programs\Phoenix VPN\user-data` |
| Portable | `user-data` next to `phoenix-vpn.exe` |
| Custom folder chosen in Setup | `<chosen folder>\user-data` |

Each account lives in its own folder under `accounts` inside `user-data`;
`accounts\secret.key` unlocks the stored passwords. Stop Phoenix VPN before
copying or replacing these files by hand.
