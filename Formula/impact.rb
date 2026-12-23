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
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.14.0/impact-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "979756e7cede2641b0fde0e66a6ae9354e65e35bc43bda584f08467d3b95534d"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.14.0/impact-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "b1daca0cace23467fbc277168cd7020f619a9e703f2731e6de52e7a95868e0f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.14.0/impact-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3f80afb5ab0c66af073b7ae5b87986ded5b1d7b1d9b0655b339123939ca00b5"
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
