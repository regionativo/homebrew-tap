class ClaudeHq < Formula
  desc "Project-first control center for Claude Code, in tmux"
  homepage "https://github.com/regionativo/claude-hq"
  url "https://github.com/regionativo/claude-hq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "866daf118cba8d078d74257476a19690d0afdce5340c4e48be1c3ac6a60c9b42"
  license "MIT"

  depends_on "fzf"
  depends_on "tmux"

  uses_from_macos "python", since: :catalina

  conflicts_with "hq", because: "both install an `hq` binary"

  def install
    libexec.install "bin", "lib", "hq.tmux", "install.sh", "config.example", "ghostty.example"
    # Run hq from the opt folder, not the Cellar: the paths it hands to tmux and to
    # Claude Code's hooks then survive `brew upgrade`.
    (bin/"hq").write_env_script opt_libexec/"bin/hq", {}
  end

  def caveats
    <<~EOS
      To write a config, and to add hq's tmux line and Claude Code hooks:
        hq setup
      hq also needs Claude Code: https://code.claude.com
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hq version")
  end
end
