# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.1.0/gfct-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "13224846d3be2fd05569206323d0c2303c3d31a9c5aa843e4c0273e0e0f7adf0"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.1.0/gfct-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2100b57c4950244c9edcf1a97b49fdadddfd465682b43671485f68176ccf46bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.1.0/gfct-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "788ac01a99105666a25aaff57a6e6c4e0d41e8b6b036844c952c1fd420b15b8c"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.1.0/gfct-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4fc6da05a042e0b05b9f5fbbcab3812d88d68fc0d30f0494caff4edeec370edf"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
