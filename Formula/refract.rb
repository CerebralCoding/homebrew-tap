class Refract < Formula
  desc "Hardware-native Zig + Metal 4 inference engine for Apple Silicon"
  homepage "https://github.com/CerebralCoding/refract"
  url "https://github.com/CerebralCoding/refract/releases/download/v0.5.6-experimental/refract-v0.5.6-experimental-macos-arm64.tar.gz"
  version "0.5.6-experimental"
  sha256 "0c81ee99e1d7824f8619118da019b99b951586d9b6bafd2037b5129365f045f6"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "refract"
  end

  def caveats
    <<~EOS
      Refract requires macOS 26 (Tahoe) or newer on Apple Silicon with Metal 4.
      Pre-converted pure 8-bit HINT8-PC checkpoints are available on Hugging Face:
        https://huggingface.co/CerebralCoding/Qwen4-35B-A3B-Refract-HINT8
        https://huggingface.co/CerebralCoding/Qwen3.8-27B-Refract-HINT8
    EOS
  end

  test do
    assert_match "refract #{version}", shell_output("#{bin}/refract --version")
  end
end
