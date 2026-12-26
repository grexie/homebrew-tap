class Vineyardd < Formula
  desc "Solid-backed decentralised P2P search index daemon and autonomous web crawler"
  homepage "https://vineyard.grexie.com"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-arm64.tar.gz"
      sha256 "f50040aba759b0e806c9aebf7e887b18c5ca7f406b8ffd175efadd4c4e730979"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-amd64.tar.gz"
      sha256 "49b4ad2c20a3bdec58762dbcacb1037736401707a32d848b006e5c06f85df935"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-arm64.tar.gz"
      sha256 "d70a851f799fb88ff2d62cc2492351e2d2dc0fc754642fd3fd5f6dba04582ccf"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-amd64.tar.gz"
      sha256 "d6e58d4435613a8cd7b853e5362c32d523c6d3c50eecafbe065b5c2c1ddd32aa"
    end
  end

  def install
    bin.install "vineyardd"
  end

  def post_install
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
