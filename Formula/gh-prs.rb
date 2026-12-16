class GhPrs < Formula
  desc "List the GitHub pull requests and issues that need your attention"
  homepage "https://github.com/denrou/gh-prs"
  license "MIT"

  on_macos do
    url "https://github.com/denrou/gh-prs/releases/download/v0.22.0/gh-prs-v0.22.0-aarch64-apple-darwin.tar.gz"
    sha256 "182b4282630d58d966cbc263d24688e02cd362fb14d6654fd2adf276840c20bd"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/denrou/gh-prs/releases/download/v0.22.0/gh-prs-v0.22.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ab4d754697a026cdf5ff1924f10814d35941988d39f3b35e7d037a00f03c5a50"
    depends_on arch: :x86_64
  end

  def install
    bin.install "gh-prs", "gh-issues"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gh-prs --version")
    assert_match version.to_s, shell_output("#{bin}/gh-issues --version")
  end
end
