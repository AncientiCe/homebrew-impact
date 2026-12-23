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
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.13.0/impact-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e66164d7169d8c6319625696311213697d567fc947e057cf82bf00b09208b19"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.13.0/impact-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed84a8f35dcaea23d0b4164a96e12771615b2cc3fdf8c4a27d41eee60c764b6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.13.0/impact-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c7f614c795682f9db188e2c929f061e1a673faa1713112c83f888fc6eb1b742"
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
