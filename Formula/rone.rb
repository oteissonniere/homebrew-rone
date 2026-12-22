# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.5"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "a8bf3a7fc1dc19aead9747a1d417d4dbf8b6ed203a420944a8755ef0aca3446b"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "bb2c1bf0f39d9d1cfc45f3cc4f50412ce8994cf3d342b55f28df2e404cdbb4bf"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "945cc28478094e153960d69814c5fae874672f613ad9452036bde5bb06e805a1"
    sha256 arm64_tahoe:   "51a06b1917712f8d8d327dfff20ed3ce58af133c1490ef90c0b85256e7ccae38"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
