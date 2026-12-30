cask "gleam" do
  version "1.0.0-beta.1"
  sha256 "0783b9b8cb52b90270f106a171d2556c856b48d1d5cc7230eb9958d0043fca57"

  url "https://github.com/nkzw-tech/gleam/releases/download/v#{version}/Gleam-darwin-arm64-#{version}.zip"
  name "Gleam"
  desc "Codex desktop client and app review workspace"
  homepage "https://github.com/nkzw-tech/gleam"

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+(?:-beta\.\d+)?)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Gleam.app"
end
