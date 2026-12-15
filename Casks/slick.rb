cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.172"
  sha256 arm:   "3efd58c868e7914536f2e06196a8dcd98d3bc910c4925a4f6a1e8bc6c735e6b8",
         intel: "6865796e1c7f716ee68d8262f5fdc639d4ed4ace72d527c80b8a28b947270b26"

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
