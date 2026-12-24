class BrowCli < Formula
  desc "Command-line tool for Brow: workspaces, questions and session moves"
  homepage "https://efimov.page/brow/"
  url "https://github.com/efim0v/brow/releases/download/0.6.0/brow-cli.zip"
  sha256 "f1dae35a210680b3bc388a341ee448b43d10694e5129f1fb2d15a1c1f7c29f2e"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "brow"
    # Grove's name for the same tool, so scripts written for grove-cli keep working.
    bin.install_symlink "brow" => "grove"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brow --version")
    assert_match "brow scan <path> [--json]", shell_output("#{bin}/brow help")
    assert_match "grove scan <path> [--json]", shell_output("#{bin}/grove help")

    system "git", "init", "--quiet", "--initial-branch=main", testpath/"project/app"
    scan = JSON.parse(shell_output("#{bin}/brow scan #{testpath}/project --json"))
    assert_equal ["app"], scan["repos"].map { |repo| repo["repo"]["dirName"] }
    assert_equal "main", scan["repos"].first["worktrees"].first["branch"]
  end
end
