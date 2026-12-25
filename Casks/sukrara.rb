cask "sukrara" do
  version "0.24.1"
  sha256 "66072706dc0d01ae7ee5b5438338fb1906c6d5909d99d8de2238dd01a72ff102"

  url "https://github.com/mauriciabad/sukrara/releases/download/mac-v#{version}/Sukrara-#{version}.dmg"
  name "Sukrara"
  desc "Live glucose from a Libre 3 wearer in the menu bar"
  homepage "https://sukrara.mauri.app/"

  # 0.x releases are GitHub prereleases, which the default GitHub strategies skip.
  livecheck do
    url :url
    regex(/^mac-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Sukrara.app"

  uninstall quit: "app.mauri.sukrara"

  zap trash: [
    "~/Library/Application Support/app.mauri.sukrara",
    "~/Library/Application Support/Sukrara",
    "~/Library/Caches/app.mauri.sukrara",
    "~/Library/Containers/app.mauri.sukrara.poc.widget",
    "~/Library/Containers/app.mauri.sukrara.widget",
    "~/Library/Group Containers/*.app.mauri.sukrara",
    "~/Library/Group Containers/*.app.mauri.sukrara.poc",
    "~/Library/HTTPStorages/app.mauri.sukrara",
    "~/Library/Logs/app.mauri.sukrara",
    "~/Library/Logs/Sukrara.log",
    "~/Library/Preferences/app.mauri.sukrara.plist",
    "~/Library/Preferences/app.mauri.sukrara.poc.plist",
    "~/Library/Sounds/app.mauri.sukrara.*.caf",
  ]
end
