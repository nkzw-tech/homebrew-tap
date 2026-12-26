cask "idee" do
  version "1.0.0-beta.0"
  sha256 "9f6d0969a34cd23417dc1bfa0b7c28ee1851455b38a9edc47652ae9cc0a482d0"

  url "https://github.com/nkzw-tech/notes/releases/download/idee-v#{version}/Idee-darwin-arm64-#{version}.zip"
  name "Idee"
  desc "Local-first Markdown and text editor"
  homepage "https://github.com/nkzw-tech/notes"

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
