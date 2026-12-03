# frozen_string_literal: true

cask "organum" do
  version "1.4.1"
  sha256 "bafd6452f5a3d883b735fab0afc091ff0b1728ed8c1f7917812c80d923a8dde1"

  url "https://github.com/UniversalSDK/Organum/releases/download/v#{version}/Organum.dmg"
  name "Organum"
  desc "Native menu bar player for YouTube Music, 4K video, and offline audio"
  homepage "https://organum.33rd.pro/"

  livecheck do
    url "https://organum.33rd.pro/api/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Organum.app"

  zap trash: [
    "~/Library/Application Support/Mooziac",
    "~/Library/Application Support/MooziacTube",
    "~/Library/Application Support/Organum",
    "~/Library/Caches/app.mooziac.mac",
    "~/Library/HTTPStorages/app.mooziac.mac",
    "~/Library/Preferences/app.mooziac.mac.plist",
    "~/Library/WebKit/app.mooziac.mac",
  ]
end
