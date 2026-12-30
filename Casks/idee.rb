cask "idee" do
  version "1.3.1"
  sha256 "718f5c7fc2c5e4ba53e56bbbf220248c6e64eeb2a5acbfcdca6ce166a9e0ffaa"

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
