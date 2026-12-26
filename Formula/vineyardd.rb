class Vineyardd < Formula
  desc "Solid-backed decentralised P2P search index daemon and autonomous web crawler"
  homepage "https://vineyard.grexie.com"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-arm64.tar.gz"
      sha256 "04b2ac2af3da896f3592db1faa223a2710a816847c83c3d4f9a6df5879066944"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-amd64.tar.gz"
      sha256 "463e0fb1df3a2a5ae6a645097d5dbd1162449f79ec944d4a7ec028ac4b5cc093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-arm64.tar.gz"
      sha256 "801f2ee91ebdff359d2093c90e4a51a3bb61c61fd589cee0041f2414f84be3e8"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-amd64.tar.gz"
      sha256 "73743bce9caaf1cc377e07d809c0c5dadda217e7e121a7a524befcb7364e772b"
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
