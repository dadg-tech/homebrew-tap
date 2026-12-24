cask "shotsnap" do
  version "1.2.1"
  sha256 "56e20a9449a9d300fdb4ee7779ec0c974803b3ec8372c85d657d77d363e5e8a5"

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
