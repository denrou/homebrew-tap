class Slack < Formula
  desc "Read and answer Slack from the terminal"
  homepage "https://github.com/denrou/slack"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/denrou/slack/releases/download/v0.25.0/slack-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "4422baf9973467d4967a057e74d5c2f132c64246eb340a4381dcee4b67363527"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/denrou/slack/releases/download/v0.25.0/slack-v0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e400565fae302f9a302768f4881578dea53186c814ee4cbd518d8095c7243920"
    end
  end

  def install
    bin.install "slack"
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      The skill that teaches Claude Code to use slack is installed with it.
      To enable it, link it once (it then follows brew upgrade):
        mkdir -p ~/.claude/skills
        ln -sfn #{opt_pkgshare}/skills/slack ~/.claude/skills/slack
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slack --version")
    assert_path_exists pkgshare/"skills/slack/SKILL.md"
  end
end
