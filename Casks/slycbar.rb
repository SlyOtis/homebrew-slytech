cask "slycbar" do
  version "1.0.9"
  sha256 "39c3a2706bb35014f0dca49cf1fa69a960919c4fef20c4e059c1e3c21c802688"

  url "https://github.com/SlyOtis/slycbar/releases/download/v#{version}/slycbar-#{version}-arm64.zip"
  name "slycbar"
  desc "Status line, menu bar tray, widget and resource guard for Claude Code"
  homepage "https://github.com/SlyOtis/slycbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "slycbar.app"
  binary "#{appdir}/slycbar.app/Contents/Helpers/slycbar"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/slycbar.app"]
    system_command "#{appdir}/slycbar.app/Contents/Helpers/slycbar", args: ["install"]
  end

  uninstall_preflight do
    system_command "#{appdir}/slycbar.app/Contents/Helpers/slycbar", args: ["uninstall"]
  end

  zap trash: "~/.cache/slycbar"
end
