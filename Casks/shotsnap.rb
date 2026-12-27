cask "shotsnap" do
  version "1.3.0"
  sha256 "3444e19346a566a42aca6c9b44495a94147aa0b29dce0f351a6a26116e3a0425"

  url "https://github.com/dadg-tech/ShotSnap/releases/download/v#{version}/ShotSnap-macOS-arm64.zip"
  name "ShotSnap"
  desc "Native macOS screenshot styler with post cleanup, OCR, pin, and quick redact"
  homepage "https://github.com/dadg-tech/ShotSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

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
