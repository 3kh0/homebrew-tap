cask "slick" do
  arch arm: "arm64", intel: "x64"

  version "2.0.183"
  sha256 arm:   "b657ac23ed012d7e42a0118cfd22ad2aaf7a644a555a6b72f941966c3e7542a2",
         intel: "2d8729d566250a039356cae03cb7169bed726dbbb8edb2e7ffae787cbd4cdd7b"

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
