cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.180"
  sha256 arm:   "17e1031a39accf8ec2c014ad4ac0ac2b33d8392c6452168a7260d0186bda095c",
         intel: "032233b85cdc2ba72f1fb240a5e19076df0d14dfde03826066d357ad317ca03c"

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
