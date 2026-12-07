class NoOneInTheRoom < Formula
  desc "Independent, read-only review skill and reviewer subagent for AI coding agents"
  homepage "https://github.com/onlybuildr-afk/no-one-in-the-room"
  # url and sha256 are rewritten by .github/workflows/publish.yml on each release.
  url "https://github.com/onlybuildr-afk/no-one-in-the-room/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"
  head "https://github.com/onlybuildr-afk/no-one-in-the-room.git", branch: "main"

  depends_on "python@3.13"

  def install
    venv = virtualenv_create(libexec, "python3.13")
    venv.pip_install buildpath/"packages/python"
    bin.install_symlink libexec/"bin/no-one-in-the-room"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/no-one-in-the-room --version") unless build.head?
    system bin/"no-one-in-the-room", "install", "--platform", "claude-code", "--with-agent", "--dir", testpath
    assert_path_exists testpath/".claude/skills/no-one-in-the-room/SKILL.md"
    assert_path_exists testpath/".claude/agents/no-one-in-the-room.md"
    system bin/"no-one-in-the-room", "uninstall", "--platform", "claude-code", "--dir", testpath
    refute_path_exists testpath/".claude/skills/no-one-in-the-room"
  end
end
