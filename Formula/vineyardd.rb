class Vineyardd < Formula
  desc "Solid-backed decentralised P2P search index daemon and autonomous web crawler"
  homepage "https://vineyard.grexie.com"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-arm64.tar.gz"
      sha256 "3f089dc3955816d9eaecc12aa9a29da06a83106fefcf7085b58bd8f7f97d0d8f"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-amd64.tar.gz"
      sha256 "e37c49549dccc68d8b2c713c79a65d39ccf45cd768968c8194e876c6b64a5f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-arm64.tar.gz"
      sha256 "bf13725259c22dc9ee029be8dbbcfb39b051477b3ed295c3c657018b2ab4ba5e"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-amd64.tar.gz"
      sha256 "7398de7583db002b29452d78f633543ff9f4fcab489405ff0c37e7a2c602d4a4"
    end
  end

  def install
    bin.install "vineyardd"
  end

  def post_install_steps
    (var/"vineyard").mkpath
  end

  service do
    run [
      opt_bin/"vineyardd",
      "--bind", "127.0.0.1:7432",
      "--data-dir", var/"vineyard",
      "--max-disk-percent", "10",
    ]
    keep_alive true
    working_dir var/"vineyard"
    log_path var/"log/vineyardd.log"
    error_log_path var/"log/vineyardd.err.log"
  end

  def caveats
    <<~EOS
      To connect your local vineyardd outbound to https://vineyard.grexie.com (no open ports):
        1. Sign in with a Passkey at https://vineyard.grexie.com
        2. Copy your one-line 'vineyardd --connect' command from Settings & Nodes
        3. Optionally configure a local search provider via BRAVE_API_KEY, TAVILY_API_KEY, EXA_API_KEY, or SEARXNG_URL

      To run vineyardd as a background service:
        brew services start vineyardd

      The polite autonomous background crawler (4 Mbps default ceiling) is enabled by default.
      Pass --no-crawl (or VINEYARD_CRAWL=0) to disable background crawling.
    EOS
  end

  test do
    assert_match "vineyardd", shell_output("#{bin}/vineyardd --help")
  end
end
