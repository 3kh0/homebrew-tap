cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.175"
  sha256 arm:   "221b7220e7ab93815e1c1435f8f28b36d6aaf03f3a80f1e8d016f2f88bf778d7",
         intel: "a72dd008bd8b8ee2066430d4dfd78a7e64285e7308a797f953e82f2ae0fa58b5"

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
