class Refract < Formula
  desc "Hardware-native Zig + Metal 4 inference engine for Apple Silicon"
  homepage "https://github.com/CerebralCoding/refract"
  url "https://github.com/CerebralCoding/refract/releases/download/v0.2.0-experimental/refract-v0.2.0-experimental-macos-arm64.tar.gz"
  version "0.2.0-experimental"
  sha256 "0f4228b913415d77f7ccd3a9c1463f65a171a5c50325882b5c9f532e0078c536"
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
