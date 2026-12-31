cask "doan" do
  version "0.1.64"
  sha256 "394ab8fb328004e7e655b2050b2bfdb9cec18ce3bb02b1d06ee2341db560ac1e"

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
