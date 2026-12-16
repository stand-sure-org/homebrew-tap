class Repokeel < Formula
  desc "GitHub governance, security posture, Git hooks, and daily workflow CLI"
  homepage "https://github.com/stand-sure-org/repokeel"
  version "0.1.0"
  license "Apache-2.0"

  depends_on "gh"
  depends_on "gitleaks"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.0/repokeel_0.1.0_darwin_arm64.tar.gz"
      sha256 "36291692da4378a5798bd7c983adeefb155cd602fee2698ad7a80ee0e9ca25d4"
    else
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.0/repokeel_0.1.0_darwin_amd64.tar.gz"
      sha256 "ed043a7540bd2a6617b31bd95cf5102d151132e83af68507897aa862ab8f6695"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.0/repokeel_0.1.0_linux_arm64.tar.gz"
      sha256 "5bd4120c43d5b3b6aba238d0cce58555016fe3c939fe64d4661ed8bab2c54fc4"
    else
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.0/repokeel_0.1.0_linux_amd64.tar.gz"
      sha256 "abbe0964ce4722ec13d159c519d9487350918f594485ec0005d2dcbe4fcf9e14"
    end
  end

  def install
    bin.install "repokeel"
  end

  def caveats
    <<~EOS
      To verify your global and local Git hook setup:
        repokeel hooks doctor
        repokeel hooks diff

      Optional personal/organization defaults live in:
        ~/.config/repokeel/config.yaml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokeel --version")
  end
end
