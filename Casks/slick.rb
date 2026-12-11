cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.169"
  sha256 arm:   "ae8e3f6caa9e4ac2dbdcba4ced9e934a22c8abfdb3760ca524ca0c5f9d2d8527",
         intel: "42a109c5d5938d7b748a35c96591b63e0066e7d3e5333b52d8656c5ac36420bf"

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
