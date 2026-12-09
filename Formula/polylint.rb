# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.38.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.38.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "29faf599d415594dba8e96dec01d035cd4b4408a4c916984282b22f14cd47907"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "26de845df3610f2a849ed5de97632fa8fd3b024746ec6abfc1ce092949d40b17"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d3e5c8f633094762e1079bf6f7df3455f2b0f495d69c35974cfe3f8b66237d30"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.38.0/poly-0.38.0-aarch64-apple-darwin.tar.gz"
  sha256 "95396c70d70f34f5d3a1ec28b62782d708ec243e08085d90e12c713191411b26"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.38.0/poly-0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "604b0b905800a8df059c75a27c47a9cac5ac1666401ae9a4da74b6f80d6e1e0d"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.38.0/poly-0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe6a4db2d2f650ca2af513e476ca8a5f50b4f9e475b0bbdc48b2b988138bc79f"
    end
  end

  def install
    bin.install("poly")
    # polylint is an alias for the same executable, not a second binary. The
    # tool is published as polylint on PyPI and @polylint/polylint on npm (the
    # unscoped poly name is taken on both registries), so someone who installed
    # it under that name will reasonably type polylint.
    bin.install_symlink(bin / "poly" => "polylint")
  end

  test do
    # Assert the whole version line, not just the number: the bare version
    # substring matched even when the build id was missing, which is how an
    # unknown-channel build once shipped unnoticed. The release archives are
    # stamped with POLY_BUILD_ID by publish.yaml.
    assert_match(
      "poly #{version} (release build v#{version}, release)",
      shell_output("#{bin}/poly --version")
    )
    # The alias is part of the shipped surface, so prove it resolves to the same
    # binary rather than trusting install_symlink to have run.
    assert_match(
      "poly #{version} (release build v#{version}, release)",
      shell_output("#{bin}/polylint --version")
    )
  end
end
