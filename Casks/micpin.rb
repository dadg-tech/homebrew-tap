cask "micpin" do
  version "0.1.2"
  sha256 "06e0ebbd1ecda2ca3ff222dd08393f279f9873942bd20c96facb480609ed8c1e"

  url "https://github.com/TaWerKa111/MicPin/releases/download/v#{version}/MicPin-macOS-arm64.zip"
  name "MicPin"
  desc "Keep your preferred microphone selected when AirPods connect"
  homepage "https://tawerka111.github.io/MicPin/"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "MicPin.app"
end
