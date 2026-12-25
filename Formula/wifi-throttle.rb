class WifiThrottle < Formula
  desc "Menu bar app that limits Wi-Fi speed per network"
  homepage "https://github.com/scbang/wifi-throttle"
  url "https://github.com/scbang/wifi-throttle/archive/refs/tags/v2.2.1.tar.gz"
  sha256 "78e2d4d70ee90dfbea43e0632208607819b9ac422f8db100d9d13a68a84870d7"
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
