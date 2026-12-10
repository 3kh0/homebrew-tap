cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.168"
  sha256 arm:   "f1e8aad433f607030589de3acf9b78cde1092b8b9f94d1f30573ddc850803b59",
         intel: "bf1be020e5dba953ad1279e09747b3d48fc9136f225b2524d428842c1907e501"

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
