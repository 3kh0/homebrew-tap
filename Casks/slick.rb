cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.170"
  sha256 arm:   "97a018077561b4ad04721f7a77bb7e4abbcbd9d196fe70a7e734fc7f17242648",
         intel: "3941520be7b03c0aee7aff28ca035e53aeec3ec6b6452d6fceca5cb9d2afdc28"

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
