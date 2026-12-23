# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.7"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "776f31d4b9b61c915a1aa2588b81fbceb29785cfc2184a1dc422701db9c91b4e"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "6f95b031c33e5c97d7a693e570d858836021aba92b475930f77aa3bb6c1f67e4"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "37772c41a1d6a775443a0000a65a0ca08aa4c2b031be637e3092b75f528cb621"
    sha256 arm64_tahoe:   "aebee7ec2cbe909e135e620112ecea26dd1630ca6c2840e02034615ee744ad46"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
