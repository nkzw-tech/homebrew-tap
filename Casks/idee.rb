cask "idee" do
  version "1.0.1-beta.2"
  sha256 "4a27ef49a5c24d9627f51e0e9e8de92c2623a61ef7a8299ec4fa1592db285227"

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
