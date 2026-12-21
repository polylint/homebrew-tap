# typed: false
# frozen_string_literal: true

# Rendered from scripts/publish/skif.rb.tmpl in polylint/skif by its release workflow; do not edit by hand.
class Skif < Formula
  desc "Fast dependency linter for JavaScript and TypeScript monorepos"
  homepage "https://github.com/polylint/skif"
  version "0.9.5"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/skif/releases/download/v0.9.5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ae44ca33970955985b223b19d3cb6f7ec5f021814f6563399ddfd9d203041c11"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3336d04848d06b0f14f31593beb5b4edcbbdc856efcfff920a0d83a492ef89cc"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "412a614020f01e8186c400af349110ee000ea08a23100ed8b217350ea8757c7e"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-aarch64-apple-darwin.tar.gz"
      sha256 "8efa5c0f1e5e2a652f151f3ac4136b08a0d70767e1431d960bad54affe4faff2"
    end

    on_intel do
      url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-x86_64-apple-darwin.tar.gz"
      sha256 "82073d129bd9a9a62515162d6bfe2f1382881cbe534d8832af25b24f512290b6"
    end
  end

  on_linux do
    # The glibc archives need glibc 2.34 (SKIF_GLIBC_FLOOR in scripts/lib/libc.sh); older systems get the static
    # musl archives. Homebrew can evaluate Linux formulae while running on macOS.
    glibc_ok = OS.linux? && OS::Linux::Glibc.system_version >= Version.new("2.34")
    on_arm do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "789f093d2ba7b502a40e6fb85fee4d53993ecad14b2aaffaf6212f6071fd03fc"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-aarch64-unknown-linux-musl.tar.gz"
        sha256 "d87074fc13da8b75ca5519a69d02aebd443183af99602aeb632bbcd8bd25a40e"
      end
    end

    on_intel do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "26d9e36fbae637e8dc7629301ab08d9542072135add067351debc468c3d12b47"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.5/skif-x86_64-unknown-linux-musl.tar.gz"
        sha256 "c6c8db5ec1867723335fa3c67808eac245ae84d4f3a64dd184e2d302d0f8ad16"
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
