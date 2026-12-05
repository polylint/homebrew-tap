# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.37.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.37.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "4cb7288762215b908520f97cda438c0305a46c3e3bd74df12aadb7ee4d0b9be3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "db51678a749478ccf1072e60f4f3d64621616787661b5f7dd4f9d527b23c3aed"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a3a8a51cd60f2ed074ba80d8f44f0d42c57ecc8ce776919d780efe814958ce08"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.37.0/poly-0.37.0-aarch64-apple-darwin.tar.gz"
  sha256 "2ef7b86f50e20f64bfbbda070fadbf3d087c3e6e104d15cd44fd3a8ca044b433"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.37.0/poly-0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e32b7e24b1120b40b6ea433ff568754d2f9b1969db7767ee12303a640fdd361e"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.37.0/poly-0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1d1874a9db843b21353673cc8907d7410125e3ac8bb4a50df002d886bbe02ad"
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
