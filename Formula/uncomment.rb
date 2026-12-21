# typed: false
# frozen_string_literal: true

class Uncomment < Formula
  desc "Fast, AST-accurate comment removal and tag-comment linting built on tree-sitter"
  homepage "https://github.com/polylint/uncomment"
  version "3.12.3"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/uncomment/releases/download/v3.12.3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "940e8577b76bccde3fd290b5bc155409bd2c5151516d5b7978b2de073a10b95b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4b30e90d3135b2f3df91ce7e493b81e1af8f97fe2e7a2cb1a4d3526d977b43b2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b870f2348384bf45a601cb55a5fed574d735f654ecea1d16fd96ae6a5cb158f6"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-aarch64-apple-darwin.tar.gz"
      sha256 "d098813e2d73639d148bc1bfaf4f19faf9462d2344202250c3772d1440a54446"
    end

    on_intel do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-x86_64-apple-darwin.tar.gz"
      sha256 "97216d15e9175151717230ad83f84c8d6507803a5aef24330140e90fa0c0fb42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bac6ca92e912f3526f622aaf109472496814f536583870b24c9bb3ad1564a886"
    end

    on_intel do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0362d60c0d9baa3bb68547beafa92c435d6afee37e6d8a573ffc57824e4e4407"
    end
  end

  def install
    bin.install "uncomment"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uncomment --version")
  end
end
