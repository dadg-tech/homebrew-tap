cask "shotsnap" do
  version "1.0.0"
  sha256 "a3d3b84ed6805d6e8fcd3d4fd51dfde1980b0266c78f7be485fc3896fccbea5c"

  url "https://github.com/dadg-tech/ShotSnap/releases/download/v#{version}/ShotSnap-macOS-arm64.zip"
  name "ShotSnap"
  desc "Native macOS screenshot styler with post cleanup, OCR, pin, and quick redact"
  homepage "https://github.com/dadg-tech/ShotSnap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ShotSnap.app"
end
