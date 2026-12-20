# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "cc7a02ec853d43760ed262bc1bfa7d054d4febda3fe7b98d65c318cf9f7e2a32"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "2fc430596a3871e8f8993b00a07b443261b888de3ec51a2a63e2703670cf2715"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "993a5cd2419558725766cd12e268b72a9bd7fd02bee10923c5370e2ccf26b6d0"
    sha256 arm64_tahoe:   "04856c923a299a24464a0448acded0c0dac8f199066d1abe0e0fa7c96aba856a"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
