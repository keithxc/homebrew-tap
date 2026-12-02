cask "silex" do
  arch arm: "arm64"

  version "1.0.3"
  sha256 "d197e1cd7addc7747a6e45c794f7e417df3c8c76b3a077f69461e9618375068a"

  url "https://github.com/keithxc/silexnib/releases/download/v#{version}/Silex-#{version}-macos-#{arch}.zip",
      verified: "github.com/keithxc/silexnib/"
  name "SilexNib"
  name "Silex"
  desc "Pure-native offline Markdown, daily notes, EPUB/PDF books, handwriting, and P2P sync"
  homepage "https://keithxc.github.io/silexnib/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Silex.app"

  shimscript = "#{staged_path}/silex.wrapper.sh"
  syncd_shimscript = "#{staged_path}/silex-syncd.wrapper.sh"

  binary shimscript, target: "silex"
  binary syncd_shimscript, target: "silex-syncd"

  preflight do
    File.write shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/Silex.app/Contents/MacOS/silex' "$@"
    EOS
    File.write syncd_shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/Silex.app/Contents/MacOS/silex-syncd' "$@"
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
