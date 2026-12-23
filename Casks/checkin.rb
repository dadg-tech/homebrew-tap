cask "checkin" do
  version "2.0.0-preview.2"
  sha256 "53543f0202470096e6e11f39aa2a41375bd06c1353325de9449392a861fa932f"

  url "https://github.com/dadg-tech/checkin-apple/releases/download/v#{version}/Check-in-2.0.0-preview-macOS.zip"
  name "Check-in"
  desc "Native local-first personal garage for tracking fuel, service, and ownership costs"
  homepage "https://github.com/dadg-tech/checkin-apple"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "CheckInMac.app"

  caveats <<~EOS
    Check-in preview builds are ad-hoc signed (unnotarized). If macOS blocks launch:
      xattr -dr com.apple.quarantine /Applications/CheckInMac.app

    Or right-click CheckInMac.app and choose Open.
  EOS
end
