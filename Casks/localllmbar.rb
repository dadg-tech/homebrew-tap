cask "localllmbar" do
  version "0.1.0"
  sha256 "545d01d6927b3b727c39c8e17a1e2c0f8570ae241dabc3c45a7fb8384eb166c1"

  url "https://github.com/dadg-tech/LocalLLMBar/releases/download/v#{version}/LocalLLMBar-macOS-arm64.zip"
  name "LocalLLMBar"
  desc "Menu bar monitor for local models and unified memory"
  homepage "https://github.com/dadg-tech/LocalLLMBar"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "LocalLLMBar.app"
end
