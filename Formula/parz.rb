class Parz < Formula
  desc "Shared IR and IDL for programming languages, with a schema REPL"
  homepage "https://github.com/OmyDaGreat/parz"
  version "0.7.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.7.0/parz-macos-arm64.tar.gz"
      sha256 "eb32be8cbef681ac6ede10099905026d8de8608d2677492fb66ea1fb131aaffd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.7.0/parz-linux-x64.tar.gz"
      sha256 "93052299a5a09edc418456647a5f13602b06e698acff2127754220bb48f748cc"
    end
    on_arm do
      url "https://github.com/OmyDaGreat/parz/releases/download/v0.7.0/parz-linux-arm64.tar.gz"
      sha256 "c211cefb0be51fdeb994b8eb04e31378b9e240b39f0d9195b8d6c41e20822d9c"
    end
  end

  def install
    bin.install "parz"
  end

  test do
    assert_match "Status", pipe_output(bin/"parz", "enum Status { pending, settled };;")
  end
end
