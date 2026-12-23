cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.178"
  sha256 arm:   "9604a6ecc7f98de9be587226e0af6e8bcb743d5a61f339c21d8a5128299adbc6",
         intel: "8fa75e00aaa77091135d92815b5201fb6139aa048420a4ef5f787416bad4c329"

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
