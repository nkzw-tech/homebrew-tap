cask "gleam" do
  version "1.0.0-beta.2"
  sha256 "2a5dc62276f156a7bc4dacd6914764cc0032badb82722a048d9deeddab4d9577"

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
