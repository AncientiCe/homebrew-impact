class Impact < Formula
  desc "Deterministic blast-radius CLI for code changes"
  homepage "https://github.com/AncientiCe/impact-rs"
  license "MIT"

  # Placeholder until the first tagged release (v0.1.0) runs .github/workflows/release.yml
  # in impact-rs, which chains into update-homebrew.yml to open a PR here with the real
  # per-platform URLs and sha256 checksums. `brew install` will fail with a checksum
  # mismatch until that PR merges — expected for a pre-release tap.

  on_macos do
    on_arm do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.11/impact-0.12.11-aarch64-apple-darwin.tar.gz"
      sha256 "01f8acdd7f746a7ffe9b5a3466231187722edfce2f0b8bdcb6304d688690b207"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.11/impact-0.12.11-x86_64-apple-darwin.tar.gz"
      sha256 "4b19e056c2be3d5450df7a34d6ee49c805b773bc7ca89bb4c93df4e5820f732f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.11/impact-0.12.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c558ddb641d487a9266d954bbc1cab5ec4d8018e8be1bb29ed4daefd486f40b"
    end
  end

  def install
    # Homebrew auto-extracts and may strip a single top-level directory.
    if File.exist?("impact")
      bin.install "impact"
    else
      cd Dir["impact-*"].first do
        bin.install "impact"
      end
    end
  end

  def caveats
    <<~EOS
      impact has been installed successfully.

      Index a project, then query the blast radius of a file:
        impact index <project>
        impact query <file>

      Register the MCP server for an agent:
        claude mcp add impact -- impact mcp

      For more information: https://github.com/AncientiCe/impact-rs
    EOS
  end

  test do
    assert_match "impact #{version}", shell_output("#{bin}/impact --version")
  end
end
