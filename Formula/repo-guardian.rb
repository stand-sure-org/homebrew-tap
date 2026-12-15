class RepoGuardian < Formula
  desc "Unified CLI for Stand Sure GitHub governance, security posture, Git hooks, and daily workflows"
  homepage "https://github.com/stand-sure-org/repo-guardian"
  url "git@github.com:stand-sure-org/repo-guardian.git",
      using:    :git,
      tag:      "v0.1.0",
      revision: "edcbbf6b411b5bdeb4635bf128839fba47d6c654"
  version "0.1.0"

  depends_on "go" => :build
  depends_on "gh"
  depends_on "gitleaks"

  def install
    ldflags = %W[
      -s -w
      -X github.com/stand-sure-org/repo-guardian/internal/cli.Version=#{version}
      -X github.com/stand-sure-org/repo-guardian/internal/cli.Commit=edcbbf6
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/repo-guardian"
  end

  def caveats
    <<~EOS
      To verify your global and local Git hook setup:
        repo-guardian hooks doctor
        repo-guardian hooks diff
    EOS
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/repo-guardian --version")
  end
end
