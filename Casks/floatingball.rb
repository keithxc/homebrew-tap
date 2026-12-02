cask "floatingball" do
  arch arm: "arm64"

  version "0.3.0"
  sha256 "9b9f8ef5f1baefd044bf6365f77d4460852e70c556676c7c9f39657ae004257c"

  url "https://github.com/keithxc/floatingball/releases/download/v#{version}/FloatingBall-#{version}-macos-#{arch}.zip",
      verified: "github.com/keithxc/floatingball/"
  name "FloatingBall"
  desc "Touch-first floating orb, Liquid Glass Control Center, App Launcher, and Quick Deck"
  homepage "https://keithxc.github.io/floatingball/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "FloatingBall.app"

  shimscript = "#{staged_path}/floatingball.wrapper.sh"
  binary shimscript, target: "floatingball"

  preflight do
    File.write shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/FloatingBall.app/Contents/MacOS/FloatingBall' "$@"
    EOS
  end

  zap trash: [
    "~/Library/Caches/FloatingBall",
    "~/Library/Caches/dev.floatingball.FloatingBall",
    "~/Library/Preferences/com.floatingball.FloatingBall.plist",
    "~/Library/Preferences/dev.floatingball.FloatingBall.plist",
  ]
end
