cask "slyed" do
  version "1.0.9"
  sha256 "1ed79c9d938cf629505ed1b995eeca53b437439e41cd30281830d257892403bd"

  url "https://github.com/SlyOtis/slyed/releases/download/v#{version}/slyed-#{version}-arm64.zip"
  name "Slyed"
  desc "Editor, plan review, tasks, memory and code index for Claude Code"
  homepage "https://github.com/SlyOtis/slyed"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  depends_on formula: "postgresql@18"

  app "Slyed.app"
  binary "#{appdir}/Slyed.app/Contents/Helpers/slyed"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Slyed.app"]
    system_command "#{appdir}/Slyed.app/Contents/Helpers/slyed", args: ["install"]
  end

  uninstall_preflight do
    system_command "#{appdir}/Slyed.app/Contents/Helpers/slyed", args: ["uninstall"]
  end

  zap trash: "~/.cache/slyed"
end
