# Developer Tools

**Developer Tools** is a multifunctional iOS utility built with SwiftUI for managing local files, editing code, previewing web pages, playing media files, and customizing the app's appearance.

Developed by **Featured**.
> [!WARNING]
> **Work in Progress:** This project is still under active development and is not finished yet. Some features may be incomplete or subject to change.
---

## Features

### 1. Workspace (File Manager & Code Editor)
* **Create Files & Folders**: Support for any custom file extension (`.html`, `.js`, `.json`, `.swift`, `.plist`, `.txt`, etc.) with built-in starter templates.
* **Built-in Code Editor**: Adjustable font size, quick-insert toolbar for HTML tags and symbols, auto-save, and live line/size counters.
* **Live HTML/JS Preview**: Integrated `WKWebView` for instant rendering and debugging of web pages with custom `User-Agent` and JavaScript toggle support.
* **Media Player (`AVKit`)**: Direct playback of audio and video files (`.mp3`, `.mp4`, `.mov`, `.m4a`, `.wav`, `.flac`, etc.) without opening raw bytes.
* **File Management & Archiving**: Long-press context menu (**Rename** / **Delete**), import from the iOS Files app, and pack selected items into `.zip` or `.ipa` archives.

### 2. Sandbox (Developer Utilities)
* **Base64** Encode & Decode.
* **URL** Encoding.
* **JSON** Pretty Print formatting.
* **Hex Dump** viewer.

### 3. Settings & Customization
* **App Language**: Switch between English (default) and Russian.
* **Alternate App Icons & Title**: Instantly change the home screen app icon and navigation header title.
* **Themes & Accent Colors**: Dark, Light, or System appearance with customizable accent colors.
* **Storage Management**: View workspace file statistics and clear local storage.

### 4. Credits
* App overview and developer information.

---

## Repository Structure

```text
├── AppMain.swift                 # App entry point (@main)
├── ContentView.swift             # Main UI, editor, media player, utilities, and settings
├── project.yml                   # XcodeGen project configuration
├── assets/                       # Source icon images (optional)
└── .github/
    └── workflows/
        └── build.yml             # GitHub Actions workflow for building Unsigned IPA
```

---

## Building `.ipa` via GitHub Actions

This repository is configured to compile an iOS `.ipa` automatically in the cloud without requiring a Mac:

1. Push the project files to your GitHub repository.
2. Open the **Actions** tab and select **Build Developer Tools IPA**.
3. Click **Run workflow** (or push to `main` / `master`).
4. Once the build finishes, download **`DeveloperTools-IPA`** from the **Artifacts** section at the bottom of the workflow summary.

---

## Installation on iOS

The generated artifact is an **Unsigned IPA** and can be installed using any standard sideloading tool:
* **Sideloadly** / **AltStore** / **SideStore** (signed with your Apple ID)
* **TrollStore** (on supported iOS versions)
* **Scarlet** / **ESign** (using a signing certificate)
