cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.173"
  sha256 arm:   "1e8527b4d9a84adbe4a9ab9e99c1dc3fdd5bba96143451363635a5d6a52e37b3",
         intel: "31b527e902d69f75125ca97329629d6869a5ab35651830a4b5d23438553b857b"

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
