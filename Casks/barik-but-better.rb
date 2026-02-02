cask "barik-but-better" do
  version "0.5.1"
  sha256 "0caa8e815b9cc1c9cae67e58a02c2f3dc8da26d9a1eb8fe1ad1838ab38c16192"

  url "https://github.com/bettercoderthanyou/barik-but-better/releases/download/v#{version}/Barik.zip"
  name "Barik (but better)"
  desc "Lightweight macOS menu bar replacement with drag-and-drop widget reordering"
  homepage "https://github.com/bettercoderthanyou/barik-but-better"

  depends_on macos: ">= :sonoma"

  app "Barik.app"

  zap trash: [
    "~/.barik-config.toml",
    "~/.config/barik",
  ]
end
