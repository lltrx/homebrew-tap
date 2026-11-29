cask "shelf-clipboard" do
  version "2.1.0"
  sha256 "a7244cc5d73e36cc477abf0fed0cb1ff508dd3cfb45c2f1bc7f09d7275526e1b"

  url "https://github.com/lltrx/shelf-clipboard/releases/download/v#{version}/Shelf-#{version}.zip"
  name "Shelf"
  desc "Local-only clipboard history manager"
  homepage "https://github.com/lltrx/shelf-clipboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Shelf.app"

  # Quit the running Shelf first; otherwise the old version keeps running after an upgrade.
  uninstall quit: "com.turkifaisal.shelf"

  zap trash: [
    "~/Library/Application Support/Shelf",
    "~/Library/Preferences/com.turkifaisal.shelf.plist",
  ]
end
