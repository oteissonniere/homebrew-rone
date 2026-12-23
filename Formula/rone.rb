# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.6"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "7d4036d3e2dcec7726376dc9d7f0ee4470f1c9959fd81c302b5d5193559d09b6"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "b9c2569cfba108e37845beef0b3d5ff26e828b97b241761b2cb64354d35e8200"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "14a042bebb47ddeb87d474852dbaf49c9df7a0b08d4ff878d96ca849728c6524"
    sha256 arm64_tahoe:   "cff7278c9d91a92d237e3114ce86550bfd6f6b1e01ddc0ed11b47a5cf9646b48"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
