class Nochrome < Formula
  desc "HTML and modern CSS to PDF renderer that needs no headless Chrome"
  homepage "https://github.com/JungHoonGhae/nochrome"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/JungHoonGhae/nochrome/releases/download/v0.1.1/nochrome-aarch64-apple-darwin.tar.gz"
      sha256 "7670764b5971340b38001e890e0389e2a016bb007e702f0853c81eec2cdb305c"
    end
    on_intel do
      url "https://github.com/JungHoonGhae/nochrome/releases/download/v0.1.1/nochrome-x86_64-apple-darwin.tar.gz"
      sha256 "2ce8d15b4dbc4348970998f7951509330d534006e93d2b43f69d73fe292c78a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JungHoonGhae/nochrome/releases/download/v0.1.1/nochrome-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ace0f3037d65b137cab0ef701f25544a55beeea7bc426127f55945aecb615a7b"
    end
    on_intel do
      url "https://github.com/JungHoonGhae/nochrome/releases/download/v0.1.1/nochrome-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1526cc9c9b1a50d10951e9725c33e720cb3c41ad3ebe7afdf01d2c68a53f941a"
    end
  end

  def install
    bin.install "nochrome"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nochrome --version")
  end
end
