# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "efafe0efaf512c319899279c70ae8a6692e690bf62ee297183e54e2f3a9d0a67"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "a5d714caf17880075de9b799e7ff3ca854c0f5beaa9e18317588ab95913d3219"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "d813a895d3a08959581cc43e8aed06e8d564f8a182d341cb012d32a051b2a33f"
    sha256 arm64_tahoe:   "e015b58c6dcd93160348d690d6b30ab9a0b4939821f2baacddaf21332cbf2413"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
