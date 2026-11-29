cask "shelf-clipboard" do
  version "2.1.0"
  sha256 "5a8418d5b16a845f3d6f53a209299c5fab652c299d5ae0baada668cc76c0d13f"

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
