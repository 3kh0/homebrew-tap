cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.171"
  sha256 arm:   "819dfa93e7d35247d221f272821798f0ddd9a0b4f21913e851ab11bdae6f7fb7",
         intel: "ca80d4a34cff08433b0093a6455c23e60800c25c006f8d6ca1beade5c33c89cd"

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
