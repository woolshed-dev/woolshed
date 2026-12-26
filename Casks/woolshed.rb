cask "woolshed" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "1bbcd46573b0fa020b01153eb1217d76cc26c026b8f8811edbf4e6e4a7d83c1c",
         intel: "307ff2d565b0b97166c827abb0315be04eea7b1e1459fc135661dd1521ae1d01"

  url "https://woolshed.dev/releases/app/#{version}/woolshed-macos-#{arch}.tar.gz"

  name "Woolshed"
  desc "Desktop app for running coding agents in terminals"
  homepage "https://woolshed.dev"

  livecheck do
    url "https://woolshed.dev/releases/app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Woolshed.app"
  binary "#{appdir}/Woolshed.app/Contents/MacOS/Woolshed", target: "woolshed"

  zap trash: [
    "~/.config/woolshed",
    "~/.config/woolshed-core",
    "~/.local/bin/woolshed",
    "~/.local/bin/woolshed-core",
    "~/.local/share/woolshed-core",
    "~/.local/state/woolshed-core",
    "~/Library/Caches/dev.woolshed.app",
    "~/Library/Preferences/dev.woolshed.app.plist",
    "~/Library/Saved Application State/dev.woolshed.app.savedState",
  ]
end
