cask "barik-but-better" do
  version :latest
  sha256 :no_check

  url "https://github.com/bettercoderthanyou/barik-but-better/releases/download/latest/Barik.zip"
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
