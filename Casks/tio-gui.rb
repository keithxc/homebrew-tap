cask "tio-gui" do
  arch arm: "arm64"

  version "1.0.1"
  sha256 "45976323be0c680d762c3d81e61e034a496104e4afe09694ffa5366afeb3923c"

  url "https://github.com/keithxc/tio-gui/releases/download/v#{version}/tio-gui-#{version}-macos-#{arch}.zip",
      verified: "github.com/keithxc/tio-gui/"
  name "tio-gui"
  desc "Native serial terminal desktop app for UART, USB-serial, and RS-485"
  homepage "https://keithxc.github.io/tio-gui/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "tio-gui.app"

  shimscript = "#{staged_path}/tio-gui.wrapper.sh"
  binary shimscript, target: "tio-gui"

  preflight do
    File.write shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/tio-gui.app/Contents/MacOS/tio-gui' "$@"
    EOS
  end

  zap trash: [
    "~/.config/tio-gui",
    "~/Library/Preferences/io.github.keithxc.tio_gui.serial.plist",
    "~/Library/Saved Application State/io.github.keithxc.tio_gui.serial.savedState",
  ]
end
