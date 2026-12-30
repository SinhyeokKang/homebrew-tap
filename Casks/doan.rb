cask "doan" do
  version "0.1.62"
  sha256 "4d51e3518ac6dde9d89abc5a9884c525df2527a8891f0fba6b039517031e3eb8"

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
