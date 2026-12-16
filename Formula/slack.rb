class Slack < Formula
  desc "Read and answer Slack from the terminal"
  homepage "https://github.com/denrou/slack"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/denrou/slack/releases/download/v0.26.0/slack-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "134a25efeee30170e5c1ef0354ee18732e26862673ed0dbd3fb5f386ef9b45c4"
    end

    on_intel do
      url "https://github.com/denrou/slack/releases/download/v0.26.0/slack-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "134a25efeee30170e5c1ef0354ee18732e26862673ed0dbd3fb5f386ef9b45c4"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_arm do
      url "https://github.com/denrou/slack/releases/download/v0.26.0/slack-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d792bbc08f368126033bdf6e95319cd600b59df1d8b8c80dbe99954cdc1d1711"
    end

    on_intel do
      url "https://github.com/denrou/slack/releases/download/v0.26.0/slack-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d792bbc08f368126033bdf6e95319cd600b59df1d8b8c80dbe99954cdc1d1711"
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
