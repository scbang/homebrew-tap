class RuncatGpuMetrics < Formula
  desc "Apple Silicon GPU metrics for RunCat Neo"
  homepage "https://github.com/scbang/runcat-gpu-metrics"
  url "https://github.com/scbang/runcat-gpu-metrics/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7c3dbd871c066b31cb58acfbc148b772fdd172b71d4d2baec0aaba672d30afa2"
  license "MIT"

  depends_on arch: :arm64
  depends_on "macmon"
  depends_on :macos

  def install
    bin.install "update-gpu.sh" => "runcat-gpu-metrics"
  end

  service do
    run opt_bin/"runcat-gpu-metrics"
    keep_alive true
    environment_variables PATH: std_service_path_env
    error_log_path var/"log/runcat-gpu-metrics.log"
  end

  def caveats
    <<~EOS
      1. Create the metrics file:
           runcat-gpu-metrics --once
      2. In RunCat Neo, add ~/.runcat/gpu.json as a Custom Metrics source.
      3. Start updating it, now and at every login:
           brew services start runcat-gpu-metrics
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/runcat-gpu-metrics --version").strip
  end
end
