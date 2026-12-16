class Repokeel < Formula
  desc "GitHub governance, security posture, Git hooks, and daily workflow CLI"
  homepage "https://github.com/stand-sure-org/repokeel"
  version "0.1.1"
  license "Apache-2.0"

  depends_on "gh"
  depends_on "gitleaks"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.1/repokeel_0.1.1_darwin_arm64.tar.gz"
      sha256 "acea728984aa943b0f851edd365d7f26b969ce2385f98e3587c13a53ecb6d7b5"
    else
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.1/repokeel_0.1.1_darwin_amd64.tar.gz"
      sha256 "afcf41aba43b00e96f623817329cfd41806899cf2528f704aca744a59e3cfae7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.1/repokeel_0.1.1_linux_arm64.tar.gz"
      sha256 "bbb54bbae19d942dae6a09196d5d2d0362e6387d462fc46687ddc298701365aa"
    else
      url "https://github.com/stand-sure-org/repokeel/releases/download/v0.1.1/repokeel_0.1.1_linux_amd64.tar.gz"
      sha256 "01cb2bb59af00db3a0883708da4f82beedb9e42c0c5f86ae7ffdeb964c7f21f9"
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

      To enable `pr watch --on-merge` hooks (requires root ownership):
        sudo install -d -o root -g wheel -m 755 /etc/repokeel /etc/repokeel/on-merge.d
        sudo install -o root -g wheel -m 755 SCRIPT /etc/repokeel/on-merge.d/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokeel --version")
  end
end
