class Ferrofin < Formula
  desc "Desktop client for Jellyfin"
  homepage "https://github.com/genericJE/ferrofin"
  url "https://github.com/genericJE/ferrofin/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "d63af520fcf0455bd0ceffc627882f55da2ee4694cf4b369d8b30e389c515021"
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
      To have Ferrofin among your other apps:
        ln -s "#{opt_prefix}/Ferrofin.app" /Applications/
    EOS
  end

  test do
    app = prefix/"Ferrofin.app"
    system "/usr/bin/codesign", "--verify", "--strict", app
    assert_equal version.to_s,
                 shell_output("plutil -extract CFBundleShortVersionString raw #{app}/Contents/Info.plist").strip
  end
end
