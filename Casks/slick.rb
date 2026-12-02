cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.165"
  sha256 arm:   "b6212ccb48a200d380b52bd61ab9401e312d65dc1be5299967fda2cf338301bb",
         intel: "687823d03169e9df859d67e36fe765c88ee9133ff2c2380f007d87533ad8fba9"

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
