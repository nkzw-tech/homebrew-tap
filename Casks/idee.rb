cask "idee" do
  version "1.0.0-beta.2"
  sha256 "395ec1a6eb1156503d6166bded1eec0c7d865d44ef37af515ab80d1519ffb776"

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
