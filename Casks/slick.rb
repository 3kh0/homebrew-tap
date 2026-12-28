cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.182"
  sha256 arm:   "d1f0164f1ee9eb6afe67ab68b36a8a2e57dec78d84e0be2c274574bdc6a9b8a1",
         intel: "2e7d8b145c8b8028e993b480d4117beb163e08b7b06a2c50030f1d21a739cc47"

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
