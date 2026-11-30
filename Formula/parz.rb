class Parz < Formula
  desc "Shared IR and IDL for programming languages, with a schema REPL"
  homepage "https://github.com/OmyDaGreat/parz"
  version "0.6.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.6.0/parz-macos-arm64.tar.gz"
      sha256 "fee307374f36f0a655e4a2fdf9c0b8d11c5bb006e5d66cfb55fee881e9b4ecbc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.6.0/parz-linux-x64.tar.gz"
      sha256 "74ff2a1904730b4b320f00ef62e79d1fb5f81fbd0c1373446ee442fd37255d9c"
    end
    on_arm do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.6.0/parz-linux-arm64.tar.gz"
      sha256 "9298c8f70eb457ae15f6fe17e8ebc5f8c0fc6ca4416ac93d92f01ee270b77fe6"
    end
  end

  def install
    bin.install "parz"
  end

  test do
    assert_match "Status", pipe_output(bin/"parz", "enum Status { pending, settled };;")
  end
end
