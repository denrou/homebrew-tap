class GhPrs < Formula
  desc "List the GitHub pull requests and issues that need your attention"
  homepage "https://github.com/denrou/gh-prs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/denrou/gh-prs/releases/download/v0.21.0/gh-prs-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "7f5ccad35d8ee43495ac440ea7d417025691aacffb84b8b7a621a1fb62b8e4ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/denrou/gh-prs/releases/download/v0.21.0/gh-prs-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e9af9cd7f6927e7bff724c6b467a2bce0678da976a498d511e946f4f47682bd"
    end
  end

  def install
    bin.install "gh-prs", "gh-issues"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gh-prs --version")
    assert_match version.to_s, shell_output("#{bin}/gh-issues --version")
  end
end
