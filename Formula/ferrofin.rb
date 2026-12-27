class Ferrofin < Formula
  desc "Desktop client for Jellyfin"
  homepage "https://github.com/genericJE/ferrofin"
  url "https://github.com/genericJE/ferrofin/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "235ed6afcacb637f8cd87af44ce5c4496402453c5f5a0f5ec0ade4e704a29b5b"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build
  depends_on :macos
  depends_on "mpv"

  def install
    system "scripts/bundle-macos.sh"
    prefix.install "target/Ferrofin.app"
    bin.write_exec_script prefix/"Ferrofin.app/Contents/MacOS/ferrofin"
  end

  def caveats
    <<~EOS
      To have Ferrofin among your other apps, copy it there, and again
      after every upgrade. A link would not do: Spotlight and Launchpad
      leave links out.
        rm -rf /Applications/Ferrofin.app
        ditto "#{opt_prefix}/Ferrofin.app" /Applications/Ferrofin.app
    EOS
  end

  test do
    app = prefix/"Ferrofin.app"
    system "/usr/bin/codesign", "--verify", "--strict", app
    assert_equal version.to_s,
                 shell_output("plutil -extract CFBundleShortVersionString raw #{app}/Contents/Info.plist").strip
  end
end
