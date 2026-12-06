class Frugalbar < Formula
  desc "Track AI usage & dev limits in the macOS menu bar"
  homepage "https://github.com/seankoji-com/frugalbar"
  url "https://github.com/seankoji-com/frugalbar/releases/download/v0.42.0/frugalbar-v0.42.0-arm64.tar.gz"
  sha256 "5f535063d7979fca66bc30791f5a0e2050e2424ea1d3ce20d2793a489d96bf9d"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "frugalbar"
    libexec.install "strata-usage-export.py", "strata-usage.sql"
    (bin/"frugalbar-strata-usage").write <<~SH
      #!/bin/sh
      exec /usr/bin/python3 "#{libexec}/strata-usage-export.py" "$@"
    SH
    chmod 0755, bin/"frugalbar-strata-usage"
  end

  service do
    run [opt_bin/"frugalbar"]
    keep_alive true
    process_type :interactive
  end

  test do
    system bin/"frugalbar", "--help"
    system bin/"frugalbar-strata-usage", "--help"
  end
end
