cask "doan" do
  version "0.1.63"
  sha256 "80d0176ebd41ad382381bfbbf00e6b64399491aff1fee12a9fecc1b0edd6151b"

  url "https://github.com/SinhyeokKang/doan-design/releases/download/v#{version}/Doan-macos-arm64.dmg"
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
