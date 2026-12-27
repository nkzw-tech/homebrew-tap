cask "idee" do
  version "1.0.1-beta.1"
  sha256 "1d7c0c298abcfee1b007382983daf5c722b74ed7a4269bdf25724842a98d40b2"

  url "https://github.com/nkzw-tech/idee/releases/download/idee-v#{version}/Idee-darwin-arm64-#{version}.zip"
  name "Idee"
  desc "Local-first Markdown and text editor"
  homepage "https://github.com/nkzw-tech/idee"

  livecheck do
    url :url
    regex(/^idee-v(\d+\.\d+\.\d+(?:-beta\.\d+)?)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Idee.app"
  binary "#{appdir}/Idee.app/Contents/Resources/app/scripts/idee"
end
