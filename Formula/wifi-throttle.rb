class WifiThrottle < Formula
  desc "Menu bar app that limits Wi-Fi speed per network"
  homepage "https://github.com/scbang/wifi-throttle"
  url "https://github.com/scbang/wifi-throttle/archive/refs/tags/v2.2.2.tar.gz"
  sha256 "a55b9df6d83a09ba1915f002939aa1a45c4d8c29728a7530a783a57627f4c659"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install Dir["build/*"]
    bin.install_symlink libexec/"wifi-throttle.sh" => "wifi-throttle"
  end

  def caveats
    <<~EOS
      Install the app and its root daemon (asks for your password):
        wifi-throttle setup
      Run it again after every upgrade.

      Before uninstalling this formula, run:
        wifi-throttle remove
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wifi-throttle version").strip
  end
end
