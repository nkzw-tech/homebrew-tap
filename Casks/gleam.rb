cask "gleam" do
  version "1.0.0-beta.5"
  sha256 "56f0e5083257938b7db298ae531cd10e3228c4b3c3cb10b48ba9428be208ffe8"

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
