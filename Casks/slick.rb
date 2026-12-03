cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.166"
  sha256 arm:   "fc8a8942a48d1c6c858c7bd3893c80c66a9787bb0e2083829f291faae2360cda",
         intel: "cb3d1c0070f47278d2ff9ab35753b57886f4b0e547365fd8a24a149fac15c23f"

  url "https://github.com/3kh0/slick/releases/download/v#{version.split(".").last}/Slick-#{version}-mac-#{arch}.zip"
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
