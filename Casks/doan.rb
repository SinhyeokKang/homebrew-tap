cask "doan" do
  version "0.1.61"
  sha256 "96ffd5ad6d1d7900753301f94354e07f914246a7e0ae4d9987e7bdba93a0ab84"

  url "https://github.com/SinhyeokKang/doan-design/releases/download/v#{version}/Doan-macos-arm64.dmg",
      verified: "github.com/SinhyeokKang/doan-design/"
  name "Doan"
  desc "Design app for coding with agents"
  homepage "https://doan.design/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Doan.app"

  uninstall quit: "design.doan.app"

  zap trash: [
    "~/Library/Application Support/doan",
    "~/Library/Caches/design.doan.app",
    "~/Library/Caches/design.doan.app.ShipIt",
    "~/Library/HTTPStorages/design.doan.app",
    "~/Library/Preferences/design.doan.app.plist",
    "~/Library/Saved Application State/design.doan.app.savedState",
  ]
end
