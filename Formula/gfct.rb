# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.0/gfct-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "3707b5643a58ecab4593cf5e44c45dde066724b1dbda9665aad2dd294d88302b"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.0/gfct-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "dcfc34e4a9438dd1e890ed9b2a422d2eca2bc8ef394d9e417479603d494f39a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.0/gfct-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7069a94aa5cb676a3ed4524cdc43bba1524e118aff354b28d2134e64b13dab44"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.0/gfct-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6411dfed4284b021bf83635a41fa97c0cb485a7bae55380dfd5a0600c1a8b105"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
