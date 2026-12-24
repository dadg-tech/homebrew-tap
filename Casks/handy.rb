cask "handy" do
  version "0.11.0"
  sha256 "51d540eda041542eac73968e4f4161e67181ca1692282701f9ca8d2a63eb9b30"

  url "https://github.com/dadg-tech/Handy/releases/download/v#{version}/Handy-#{version}-arm64.zip"
  name "Handy"
  desc "Native speech-to-text dictation and voice assistant"
  homepage "https://github.com/dadg-tech/Handy"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "homebrew/cask/handy"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Handy.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. If macOS blocks launch,
    verify the source before using System Settings → Privacy & Security → Open Anyway.
    Then grant Microphone and Accessibility permissions when prompted.
  EOS
end
