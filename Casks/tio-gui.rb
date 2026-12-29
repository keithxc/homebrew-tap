cask "tio-gui" do
  arch arm: "arm64"

  version "1.1.2"
  sha256 "dabeb87204c1e0b5a2256b6072ce39cfd742d14f3764bb0665b407d875b930bb"

  url "https://github.com/keithxc/tio-gui/releases/download/v#{version}/tio-gui-#{version}-macos-#{arch}.zip"
  name "tio-gui"
  desc "Native serial terminal desktop app for UART, USB-serial, and RS-485"
  homepage "https://keithxc.github.io/tio-gui/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "tio-gui.app"
  binary "#{staged_path}/tio-gui.wrapper.sh", target: "tio-gui"

  preflight_steps do
    write_file "{{staged_path}}/tio-gui.wrapper.sh", <<~EOS
      #!/bin/sh
      exec '{{appdir}}/tio-gui.app/Contents/MacOS/tio-gui' "$@"
    EOS
  end

  zap trash: [
    "~/.config/tio-gui",
    "~/Library/Preferences/io.github.keithxc.tio_gui.serial.plist",
    "~/Library/Saved Application State/io.github.keithxc.tio_gui.serial.savedState",
  ]
end
