cask "shotsnap" do
  version "1.0.1"
  sha256 "785eee86cabc0be554dfb7279a61e9dde571270802e3ef7f0a96b7bd215af8d6"

  url "https://github.com/dadg-tech/ShotSnap/releases/download/v#{version}/ShotSnap-macOS-arm64.zip"
  name "ShotSnap"
  desc "Native macOS screenshot styler with post cleanup, OCR, pin, and quick redact"
  homepage "https://github.com/dadg-tech/ShotSnap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ShotSnap.app"
end
