# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.4.0/gfct-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "83f36db8a247b6673825191d98821eb298feed505f906af3e70623264beeff7d"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.4.0/gfct-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "51798c88488b72f586fb41c288acede7c9cbe8ee5e5300ba9a9f2de45d8ad6b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.4.0/gfct-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f40b3ec926469a33d789a7b624eb34870912f44960ad6c0353a5223cb1a2a718"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.4.0/gfct-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3948f7c672ca66cdda75c6e2df040325216d34014ca5a5eb73c22c1d20a90bbf"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
