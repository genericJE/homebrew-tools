class Ferrofin < Formula
  desc "Desktop client for Jellyfin"
  homepage "https://github.com/genericJE/ferrofin"
  url "https://github.com/genericJE/ferrofin/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "93ede2c503af458c488b8128d7c1c2e3981431586766f2f1f515a4e0303ad1d9"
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
