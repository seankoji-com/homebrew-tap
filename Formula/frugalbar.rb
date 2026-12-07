class Frugalbar < Formula
  desc "Track AI usage & dev limits in the macOS menu bar"
  homepage "https://github.com/seankoji-com/frugalbar"
  url "https://github.com/seankoji-com/frugalbar/releases/download/v0.42.5/frugalbar-v0.42.5-arm64.tar.gz"
  sha256 "f06a7812e9daaa57164b1acf21f58465eb2f6d9c42e95c39e954b5553fab8f8e"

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
