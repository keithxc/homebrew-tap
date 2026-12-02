cask "deskport" do
  arch arm: "arm64"

  version "2.9.4"
  sha256 "877124f88d969cedd8bd052cffaa8ea82a2c5f538c96fa16b5468679909cae8d"

  url "https://github.com/keithxc/deskport/releases/download/v#{version}/DeskPort-#{version}-macos-#{arch}.zip"
  name "DeskPort"
  desc "Open-source remote desktop viewer and host with adaptive virtual display"
  homepage "https://keithxc.github.io/deskport/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "DeskPort.app"
  binary "#{staged_path}/deskport.wrapper.sh", target: "deskport"

  preflight_steps do
    write_file "{{staged_path}}/deskport.wrapper.sh", <<~EOS
      #!/bin/sh
      exec '{{appdir}}/DeskPort.app/Contents/MacOS/DeskPort' "$@"
    EOS
  end

  zap trash: [
    "~/Library/Application Support/DeskPort",
    "~/Library/Caches/DeskPort",
    "~/Library/Preferences/DeskPort",
    "~/Library/Preferences/io.github.keithxc.deskport.DeskPort.plist",
    "~/Library/Saved Application State/io.github.keithxc.DeskPort.savedState",
  ]
end
