# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.4.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "240bc06c95028defc71d46a38722ccb4049954f176264d05232a7bbc6f97f78b"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "5a7a108c3d8b40d0107cef2784d0613b2d7b9d2768f68a6ec32b46570af65b5d"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "73cf779f176ced7d005f52fa6d6418cff273be4e5943647de50186300d57ae86"
    sha256 arm64_tahoe:   "788685eb09cff3e5b1be2a79893f5bd13892cd0ba328388215cc3aee085ef538"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
