cask "silex" do
  arch arm: "arm64"

  version "1.0.5"
  sha256 "338253ba60779a7ac0ea440721421923e8307f60bf4e58a54630208e03a9fc2b"

  url "https://github.com/keithxc/silexnib/releases/download/v#{version}/Silex-#{version}-macos-#{arch}.zip"
  name "Silex"
  desc "Offline Markdown, daily notes, EPUB/PDF reader, handwriting, and P2P sync"
  homepage "https://keithxc.github.io/silexnib/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Silex.app"
  binary "#{staged_path}/silex.wrapper.sh", target: "silex"
  binary "#{staged_path}/silex-syncd.wrapper.sh", target: "silex-syncd"

  preflight_steps do
    write_file "{{staged_path}}/silex.wrapper.sh", <<~EOS
      #!/bin/sh
      exec '{{appdir}}/Silex.app/Contents/MacOS/silex' "$@"
    EOS
    write_file "{{staged_path}}/silex-syncd.wrapper.sh", <<~EOS
      #!/bin/sh
      exec '{{appdir}}/Silex.app/Contents/MacOS/silex-syncd' "$@"
    EOS
  end

  zap trash: [
    "~/Library/Application Support/keithxc/silex",
    "~/Library/Caches/keithxc/silex",
    "~/Library/Caches/silex",
    "~/Library/Preferences/com.keithxc.silex.plist",
    "~/Library/Saved Application State/com.keithxc.silex.savedState",
  ]
end
