# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.4"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e881ec3f34865c0987453e8e5b8c0dba3f52baa3d4984b3525053487a39e7e0a"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "270dfdb86bff4dc93334f843212cd70184b68d891e9c4733f94c88f95ba8e934"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "21f150fdebdeb6fa74cd4ed2293f7428fbad0c9d87b4fc6f13f95e1ebc0288f0"
    sha256 arm64_tahoe:   "9e7ca568db4dc8ba87d65d9995050d1a18e423d87bbfaf0477a78fd712d48776"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
