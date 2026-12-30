cask "idee" do
  version "1.3.0"
  sha256 "ee079fe723d43b408b0948ebe07c691c9f39a49a47054b2c141b8fb379455985"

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
