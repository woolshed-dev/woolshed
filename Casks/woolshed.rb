cask "woolshed" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.9"
  sha256 arm:   "6b6fef61c3367d85d6a2936c1edd2c06694d3f5fc55fe2d0588f111a3f789f97",
         intel: "39ab57ea1976c42530ffbe7670327e50cf5c0271998ace84af5dc72fab3f0c9b"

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
