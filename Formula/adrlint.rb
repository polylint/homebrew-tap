# typed: false
# frozen_string_literal: true

# Rendered by xberg-io/actions/publish-homebrew-source-formulas from scripts/publish/adrlint.rb.tmpl
# in polylint/adrlint; the bottle block is merged in afterwards. Do not edit by hand.
class Adrlint < Formula
  desc "Lint and format MADR architecture decision records"
  homepage "https://github.com/polylint/adrlint"
  version "0.6.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/adrlint/releases/download/v0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "c6ee611416900d9fece536434631b7220e321a0532c70eb724ef67a0b8de834c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d2e8615eb606c377a13a4249caf4b8c26e5d0068a6b671ce4d4a846277854c32"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "33195ec21faf83de84d59494ac0fe8a9f70635cf82fc0c0ba61c9310ef548c41"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-apple-darwin.tar.gz"
      sha256 "a8dfe05d7a9313570e216fadee70a9751efa4e848064dc7324137d46faded3e8"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-apple-darwin.tar.gz"
      sha256 "29beaf212ca8ed7dc30b40bbfbb0d58003d8965bd42cea5dc5a9886248dfede2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8158619c61e44caab5af652e1e7f9b5cebfa414f9db99628c4928e1a4a27760e"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08d2949504a84f201be4ab4b610a4f98321d2468a5319d5b9bcb680ffbff2f87"
    end
  end

  def install
    bin.install "adrlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adrlint --version")
  end
end
