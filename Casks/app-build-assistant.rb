cask "app-build-assistant" do
  version "1.0.6,10006"
  sha256 "f376300bca8f866a6b5383a0ad4bc9a4bc0ef02900f3081c77f0d7d529c2ee90"

  url "https://github.com/DreamToBePig/Some/releases/download/v#{version.csv.first}/AppBuildAssistant-#{version.csv.first}-#{version.csv.second}-macos-universal.dmg"
  name "App 构建助手"
  desc "Build and package Android, iOS and Kotlin Multiplatform apps"
  homepage "https://github.com/DreamToBePig/Some"

  depends_on macos: ">= :sonoma"

  app "App 构建助手.app"
  binary "#{appdir}/App 构建助手.app/Contents/Helpers/app-build"
end
