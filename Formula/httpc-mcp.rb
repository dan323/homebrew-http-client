class HttpcMcp < Formula
  desc "MCP server for running the requests of .http files from a coding agent"
  homepage "https://dan323.github.io/http-client/agents/"
  url "https://github.com/dan323/http-client/releases/download/v1.2.0/httpc-mcp-1.2.0.tar"
  sha256 "10ca61c4afa9dd1e29e98605fe0fe726953cda4b8952f3a36176c880a5c80509"
  license "MIT"

  depends_on "openjdk@21"

  def install
    rm Dir["bin/*.bat"]
    libexec.install Dir["*"]
    (bin/"httpc-mcp").write_env_script libexec/"bin/httpc-mcp", Language::Java.overridable_java_home_env("21")
  end

  def caveats
    <<~EOS
      The server is started by your agent's program, not by you. Give it the folders it may read:
      https://dan323.github.io/http-client/agents/
    EOS
  end

  test do
    request = '{"jsonrpc":"2.0","id":1,"method":"initialize",' \
              '"params":{"protocolVersion":"2025-06-18","capabilities":{},' \
              '"clientInfo":{"name":"brew","version":"1"}}}'
    assert_match '"name":"httpc-mcp"', pipe_output("#{bin}/httpc-mcp --root #{testpath}", "#{request}\n", 0)
  end
end
