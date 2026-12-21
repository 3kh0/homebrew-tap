cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.177"
  sha256 arm:   "af116a1e858e6a04fff1a6fbd25fd102ea4bac3bd53223b75281f060b98a8728",
         intel: "ad4c8dc8c0764198ce344332dadebf9e1780a72d3be8762afd70a4e0e93ae2c6"

  url "https://github.com/3kh0/slick/releases/download/v#{version.patch}/Slick-#{version}-mac-#{arch}.zip"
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
