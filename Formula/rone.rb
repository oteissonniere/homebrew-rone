# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.9"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "17ac052ecd861a5ba03d173e6638c25367c7d5a06d6a85919787307c5b494fa6"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "8d34b2b8d60c6b09078b7824a2053612b9f8f9aed1436ad843f61965b746f176"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "b2ea4243ed116c02d80eaa966894f41c1ee415e484a90b04732ce5f2c1a2a14a"
    sha256 arm64_tahoe:   "c95e4b1512d79fe8d034b0f9b40605b2a03597c0736af57b3b0061a5932aa284"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
