name: Build Developer Tools IPA

on:
  push:
    branches: [ main, master ]
  workflow_dispatch:

jobs:
  build:
    runs-on: macos-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Prepare AppIcon and Alternate Icons
        run: |
          mkdir -p Assets.xcassets/AppIcon.appiconset
          cat << 'EOF' > Assets.xcassets/AppIcon.appiconset/Contents.json
          {
            "images" : [
              {
                "filename" : "AppIcon.png",
                "idiom" : "universal",
                "platform" : "ios",
                "size" : "1024x1024"
              }
            ],
            "info" : { "author" : "xcode", "version" : 1 }
          }
          EOF

          python3 - << 'EOF'
          import os, zlib, struct, subprocess

          def make_png(w, h, r, g, b, path):
              raw = b"".join(b"\x00" + bytes([r, g, b]) * w for _ in range(h))
              def chunk(tag, data):
                  return struct.pack("!I", len(data)) + tag + data + struct.pack("!I", zlib.crc32(tag + data) & 0xffffffff)
              ihdr = struct.pack("!IIBBBBB", w, h, 8, 2, 0, 0, 0)
              with open(path, "wb") as f:
                  f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b""))

          converted = False
          for candidate in ["assets/settings.png", "assets/settings.webp", "assets/ayugram.png", "assets/sideloadly.png"]:
              if os.path.exists(candidate):
                  subprocess.run(["sips", "-s", "format", "png", "-z", "1024", "1024", candidate, "--out", "Assets.xcassets/AppIcon.appiconset/AppIcon.png"], check=False)
                  if os.path.exists("Assets.xcassets/AppIcon.appiconset/AppIcon.png"):
                      converted = True
                      break

          if not converted:
              make_png(1024, 1024, 24, 28, 36, "Assets.xcassets/AppIcon.appiconset/AppIcon.png")

          alt_icons = [
              ("settings", (142, 142, 147)),
              ("", (88, 86, 214))
          ]

          for name, fallback_rgb in alt_icons:
              src = None
              for ext in ["png", "jpg", "jpeg", "webp"]:
                  p = f"assets/{name}.{ext}"
                  if os.path.exists(p):
                      src = p
                      break
              for scale, size in [("2x", 120), ("3x", 180)]:
                  out_path = f"{name}@{scale}.png"
                  if src:
                      subprocess.run(["sips", "-s", "format", "png", "-z", str(size), str(size), src, "--out", out_path], check=False)
                  if not os.path.exists(out_path):
                      make_png(size, size, fallback_rgb[0], fallback_rgb[1], fallback_rgb[2], out_path)
          EOF

      - name: Install XcodeGen
        run: brew install xcodegen

      - name: Generate Xcode Project
        run: xcodegen generate

      - name: Build App
        run: |
          xcodebuild -project DeveloperTools.xcodeproj \
            -scheme DeveloperTools \
            -configuration Release \
            -sdk iphoneos \
            -destination "generic/platform=iOS" \
            -derivedDataPath build \
            CODE_SIGN_IDENTITY="" \
            CODE_SIGNING_REQUIRED=NO \
            CODE_SIGNING_ALLOWED=NO

      - name: Package IPA
        run: |
          mkdir -p Payload
          cp -r build/Build/Products/Release-iphoneos/DeveloperTools.app Payload/
          zip -r DeveloperTools.ipa Payload

      - name: Upload IPA Artifact
        uses: actions/upload-artifact@v4
        with:
          name: DeveloperTools-IPA
          path: DeveloperTools.ipa
