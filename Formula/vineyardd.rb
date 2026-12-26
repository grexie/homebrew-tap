class Vineyardd < Formula
  desc "Solid-backed decentralised P2P search index daemon and autonomous web crawler"
  homepage "https://vineyard.grexie.com"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-arm64.tar.gz"
      sha256 "54ac6ac99380c7497dfba7789267f11bd011ee2ee543f965dc11db05782346b8"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-amd64.tar.gz"
      sha256 "8771f4433b89a74a675a4d741d6e0c2d111b8c4761757452cdd7c2e260731cf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-arm64.tar.gz"
      sha256 "c73131ae5b1e6e4e8031df76bc30f03d04b648d1f646338a2af9f27787ca30cf"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-amd64.tar.gz"
      sha256 "75641b3b60bbd4f57d840a4b2a730d036ba734636eb22fb9e3d3d4c89ec4d769"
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
