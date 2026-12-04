cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.167"
  sha256 arm:   "1f13f87f0b6ecf3c74ac909c36fe19dba1a0ba32a7c0796fad713a8a32c16328",
         intel: "0fab23f979bf4ff0e1d589c0a15303008db2b5e2be917f950d44d94f9c0c5021"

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
