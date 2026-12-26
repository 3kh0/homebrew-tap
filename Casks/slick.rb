cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.181"
  sha256 arm:   "0283a0e9b1004d29e54e70f1da179babeadba6cf81b357f2430373e1a814b40d",
         intel: "2b954e4c3870cc3946f937e6ec02cf941b199be23183bb427e85f667e410247d"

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
