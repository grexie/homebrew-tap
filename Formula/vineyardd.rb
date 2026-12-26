class Vineyardd < Formula
  desc "Solid-backed decentralised P2P search index daemon and autonomous web crawler"
  homepage "https://vineyard.grexie.com"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-arm64.tar.gz"
      sha256 "6eaf66489ed5dc96312d115e4d1bc6aec867092ddb4d2c996104f3b1a0622eb2"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-darwin-amd64.tar.gz"
      sha256 "e5659c5231c05f452fdde1f4f9ba504927d80d02b6c8f3c627aad81a23d63ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-arm64.tar.gz"
      sha256 "2be23ab913198ecb2d9828d37e1a3a10e0837676576584557554d1f8f373e7d9"
    end

    on_intel do
      url "https://github.com/grexie/vineyard/releases/download/v#{version}/vineyardd-linux-amd64.tar.gz"
      sha256 "7d9cee62c326be91643f3256e511d91b1982da5eefde875d6da8d5a63fdb14d3"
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
