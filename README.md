# SWod (Stealth Menu iOS)

A lightweight, dark-themed SwiftUI concept app for iOS featuring a customizable navigation interface, dynamic app icon switching, and stealth UI masking presets.

## ✨ Features

- **Dark Mode UI:** Clean, OLED-friendly black interface built entirely with SwiftUI.
- **Two-Tab Navigation:**
  - **Apps:** Main dashboard view with stealth mode status indicator and package list placeholder.
  - **Settings:** Full visual customization panel.
- **Dynamic App Icons:** Switch between 3 alternate home screen icons directly from the app (`UIApplication.shared.setAlternateIconName`).
- **Stealth Masking & Renaming:** Customize the in-app navigation title or apply one-tap presets (Calculator, Notes, System Settings) to disguise the interface.
- **Automated Cloud Build:** Configured with XcodeGen and GitHub Actions to compile an unsigned `.ipa` automatically without needing a local Mac.

## 🛠 Project Structure

```text
SWod/
├── AppMain.swift              # App entry point & dark theme configuration
├── ContentView.swift          # Main UI (Apps & Settings tabs, icon switcher, presets)
├── project.yml                # XcodeGen configuration file
└── .github/
    └── workflows/
        └── build.yml          # GitHub Actions CI workflow for unsigned .ipa build
```

## 🚀 How to Build (.IPA)

This repository uses **GitHub Actions** to build the project on a cloud macOS runner:

1. Fork or push changes to the `main` branch.
2. Navigate to the **Actions** tab in your repository.
3. Select the latest workflow run and wait for the build to complete.
4. Scroll down to **Artifacts** and download **`StealthMenuApp-IPA`**.
5. Extract the `.zip` archive to get the unsigned `.ipa` file, then sideload it using **TrollStore**, **Sideloadly**, or **AltStore**.

## 📋 Requirements

- iOS 15.0 or later
- Sideloading utility (TrollStore / Sideloadly / AltStore) for installation

---

*Disclaimer: This project is a UI prototype created for educational and customization purposes.*
