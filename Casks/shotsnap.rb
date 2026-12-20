cask "shotsnap" do
  version "1.0.2"
  sha256 "652417e6d87dd7830d223c52a6ad0ca041bf27ef203f40313374eeb147a575db"

  url "https://github.com/dadg-tech/ShotSnap/releases/download/v#{version}/ShotSnap-macOS-arm64.zip"
  name "ShotSnap"
  desc "Native macOS screenshot styler with post cleanup, OCR, pin, and quick redact"
  homepage "https://github.com/dadg-tech/ShotSnap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ShotSnap.app"

  caveats <<~EOS
    ShotSnap releases are ad-hoc signed (unnotarized). If macOS blocks launch:
      xattr -cr /Applications/ShotSnap.app

    Or allow it in System Settings → Privacy & Security → Open Anyway.
    Then grant Screen Recording and Accessibility from the menu-bar icon.
  EOS
end
