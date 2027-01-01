cask "gleam" do
  version "1.0.0-beta.4"
  sha256 "d2c1e26a66c9c0baf13a1ef9480b9a1c82ab4de7fbe2b378574415ac3facea2c"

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
