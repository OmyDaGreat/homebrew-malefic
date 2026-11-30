class Kommit < Formula
  desc "Conventional commit message generator driven by a YAML config"
  homepage "https://github.com/OmyDaGreat/Kommit"
  version "5.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OmyDaGreat/Kommit/releases/download/v5.2.0/kommit-macos-arm64.tar.gz"
      sha256 "024618324c6bfd334beb1d13d7454fc101256e6e2f40f872d9a61bf5f38a24f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OmyDaGreat/Kommit/releases/download/v5.2.0/kommit-linux-x64.tar.gz"
      sha256 "23b1c427a6569858cf5372c35c6dfb6aec3a90adef229bfdc3871b1ea77c0b72"
    end
  end

  def install
    bin.install "kommit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kommit --version")
  end
end
