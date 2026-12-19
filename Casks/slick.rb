cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.174"
  sha256 arm:   "09753f2df11627f24fc905f1f010ed206823d5cce402ac3052a4bdeba40d8a8f",
         intel: "9652d848e3127a55aa6d16fc4b28a85119826319aad4e2d7a83bb9ac1289e63a"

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
