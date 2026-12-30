# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.5.0/gfct-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "de132fb651aa8ba9ca3438e06a9b976c7f460ac1e34d43158676f9db011d6480"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.5.0/gfct-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "0da19e9b109d86d05f8cf18a4fd685242ff2f93171be008efbb0d58e064086f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.5.0/gfct-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9fa5b70101a303d23ef67e71abc61a932b7798ee2c1895ba6f8bd08e2221760"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.5.0/gfct-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "176e935164a7b2c22cba443aed89309d81bb047af757e4da22505fce7c31b93e"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
