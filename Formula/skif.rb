# typed: false
# frozen_string_literal: true

# Rendered from scripts/publish/skif.rb.tmpl in polylint/skif by its release workflow; do not edit by hand.
class Skif < Formula
  desc "Fast dependency linter for JavaScript and TypeScript monorepos"
  homepage "https://github.com/polylint/skif"
  version "0.9.6"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/skif/releases/download/v0.9.6"
    sha256 cellar: :any_skip_relocation, arm64_linux: "628fcc2ad836526c6389263843a1a721902f3785d9245d2cfc2fdd48e660fc85"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0f555211ac5aa00a3b018ed72ad4e29290f96e8bd840fe0416272039c1b91cca"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b6fef19982e8d27878dd254d9c7b0e381c15136b95ae4ce259cf1de97a866d29"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-aarch64-apple-darwin.tar.gz"
      sha256 "4e248d06c7227f51d4043d6db0d658de10bc7fd544052b17bc634e4004534f95"
    end

    on_intel do
      url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-x86_64-apple-darwin.tar.gz"
      sha256 "2820c88581e70c1351cfa56a446e1753f77599b15b81ccc6677cc315424a3e45"
    end
  end

  on_linux do
    # The glibc archives need glibc 2.34 (SKIF_GLIBC_FLOOR in scripts/lib/libc.sh); older systems get the static
    # musl archives. Homebrew can evaluate Linux formulae while running on macOS.
    glibc_ok = OS.linux? && OS::Linux::Glibc.system_version >= Version.new("2.34")
    on_arm do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "3a65e4db4d926e35e0fa52b82e578a011d3c77ad86073fefa559feea5d493162"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-aarch64-unknown-linux-musl.tar.gz"
        sha256 "15ccecab21beacf04c9f552c51eb90f571a0f415cacfb8b48790db80dff1bc0b"
      end
    end

    on_intel do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "b3efb856cb0edf7b3e629cf62b01784392231ea5081156cd04fbb1d2d2de2876"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.6/skif-x86_64-unknown-linux-musl.tar.gz"
        sha256 "f702b8f422f570db43c7b298882a5db5b9b16826737c82a3f26393a3832d0e04"
      end
    end
  end

  # The Linux bottles are built on runners with a recent glibc, so they carry the glibc archive. Below the floor the
  # bottle is skipped and the formula installs the musl archive selected above.
  pour_bottle? do
    reason "The Linux bottle carries the glibc build of skif, which needs glibc 2.34 or newer."
    satisfy { !OS.linux? || OS::Linux::Glibc.system_version >= Version.new("2.34") }
  end

  def install
    bin.install "skif"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skif --version")
  end
end
