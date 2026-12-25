# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.40.1"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.40.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "902d4ca8d2e2f5e0eacf1f0c79dd5e589f9bc2a5a2f81691aae812152cb78b3d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bb51a0c08beccd981e038bf72af6aeb9f3c8a2a28148cc7d15d730269e2c8957"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.40.1/poly-0.40.1-aarch64-apple-darwin.tar.gz"
  sha256 "57f5a55fdcbf3e29afe84484fca0a40b09956f1ce8af599a3686ecaac8dd3ddf"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.40.1/poly-0.40.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce09926b29890758d5112888c327bf55388548962ef880422beecca84e8a9965"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.40.1/poly-0.40.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a8edabb553c0e722722ff27587b0681a14a072006dc6bfd2ccd96f4aa28e5fe"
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
