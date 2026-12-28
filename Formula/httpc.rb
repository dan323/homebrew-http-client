class Httpc < Formula
  desc "Run .http files from the terminal, in CI and from a coding agent"
  homepage "https://dan323.github.io/http-client/"
  url "https://github.com/dan323/http-client/releases/download/v1.1.1/httpc-1.1.1.tar"
  sha256 "363539ca0ede60e4d2557c6b07001f8e034822259a86cf95a0393d5445142d30"
  license "MIT"

  depends_on "openjdk@21"

  def install
    rm Dir["bin/*.bat"]
    libexec.install Dir["*"]
    (bin/"httpc").write_env_script libexec/"bin/httpc", Language::Java.overridable_java_home_env("21")
  end

  test do
    (testpath/"a.http").write "GET https://example.com/\n"
    assert_match "GET", shell_output("#{bin}/httpc --list #{testpath}/a.http")
  end
end
