class Freshen < Formula
  desc "Manage Git repositories and self-hosted GitHub Actions runners"
  homepage "https://github.com/seankoji-com/freshen"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/seankoji-com/freshen/releases/download/v0.2.0/freshen_0.2.0_darwin_arm64.tar.gz"
      sha256 "2aacca9a06fa9507cd44f933cb3cae838073a9180c7e5a0dfa3b70474e6a9bf0"
    else
      url "https://github.com/seankoji-com/freshen/releases/download/v0.2.0/freshen_0.2.0_darwin_amd64.tar.gz"
      sha256 "cad224efc3b071d1bb7757273a4fca2d91873e16d0ffaf9ae8c7d45d4083d108"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/seankoji-com/freshen/releases/download/v0.2.0/freshen_0.2.0_linux_arm64.tar.gz"
      sha256 "97b27272622e07eb8e618e8dd86834c1eaf25b369140dcba8588d3a8815431c5"
    else
      url "https://github.com/seankoji-com/freshen/releases/download/v0.2.0/freshen_0.2.0_linux_amd64.tar.gz"
      sha256 "f0550e6d011b4a224e5358dfaf7552f8d0ec09ce3d78f3e60525d7c6a5bbc65e"
    end
  end

  def install
    bin.install "freshen"
  end

  test do
    assert_match "freshen v0.2.0", shell_output("#{bin}/freshen -v")
    assert_match "freshen fleet status", shell_output("#{bin}/freshen fleet --help")
  end
end
