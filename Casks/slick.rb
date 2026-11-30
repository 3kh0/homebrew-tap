cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.164"
  sha256 arm:   "9d758677343dd75ced6225ef0ac1ffd6a1d2eaa99c549216631d180307aaf68e",
         intel: "da5a9ad9ae480c651469c9de917f3148b40c8df55e9cf6d3a9c30004c95f27f8"

  url "https://github.com/3kh0/slick/releases/download/v#{version.split(".").last}/Slick-#{version}-mac-#{arch}.zip"
  name "Slick"
  desc "Slack client with custom themes and plugins"
  homepage "https://github.com/3kh0/slick"

  livecheck do
    url :url
    regex(/^v(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      "2.0.#{match[1]}" if match
    end
  end

  auto_updates true
  depends_on cask: "slack"
  depends_on macos: :ventura

  app "Slick.app"

  zap trash: "~/Library/Application Support/Slick"
end
