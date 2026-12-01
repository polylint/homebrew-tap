# typed: false
# frozen_string_literal: true

# Rendered by xberg-io/actions/publish-homebrew-source-formulas from scripts/publish/adrlint.rb.tmpl
# in polylint/adrlint; the bottle block is merged in afterwards. Do not edit by hand.
class Adrlint < Formula
  desc "Lint and format MADR architecture decision records"
  homepage "https://github.com/polylint/adrlint"
  version "0.5.4"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/adrlint/releases/download/v0.5.4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "4042a387efa7638e4b6d3ce8ac53f827f4a890498dc90f16004c3915e6267d54"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "275d07fff42eac26f0dd7d3fa6a20a10f07d7a3a9f13f7edea701db2db1371d9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1cc7596fc3234694d986dbca7c54f0721628f415bf1a7249fcafacc0c8a17216"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-apple-darwin.tar.gz"
      sha256 "d17015b554710da40a45a14b9a0d656838b4e17b0b1d05686a2b3cc32e03522e"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-apple-darwin.tar.gz"
      sha256 "0aa89749979ebb63a886535124b4bf2b507356c2d14f69cf0f996358a48b2060"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "922236165b90fef8fedd5767306c9791cc767c14c30438ee4e3e2f4e0ed18255"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c57f6806aff96ba8d0202a7b400d30a07197c3faa2077ea137e98f4edc35bf15"
    end
  end

  def install
    bin.install "adrlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adrlint --version")
  end
end
