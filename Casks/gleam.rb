cask "gleam" do
  version "1.0.0-beta.6"
  sha256 "87217102c4430cfe2c74d317dfd612f9386d292556d981a38bc11962fceb5187"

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
