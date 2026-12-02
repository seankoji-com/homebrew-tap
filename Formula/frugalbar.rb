class Frugalbar < Formula
  desc "Track AI usage & dev limits in the macOS menu bar"
  homepage "https://github.com/seankoji-com/frugalbar"
  url "https://github.com/seankoji-com/frugalbar/releases/download/v0.39.0/frugalbar-v0.39.0-arm64.tar.gz"
  sha256 "17b4a5168e3b6578d26ee94e155c9c65c938626f09fd8c82b25b7f315fb42d05"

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
