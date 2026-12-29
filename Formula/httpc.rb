class Httpc < Formula
  desc "Run .http files from the terminal, in CI and from a coding agent"
  homepage "https://dan323.github.io/http-client/"
  url "https://github.com/dan323/http-client/releases/download/v1.2.0/httpc-1.2.0.tar"
  sha256 "ec39711cb8f285c8df44541015b8e74807b1efd64464e50fdc51801a9c1ed1ab"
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
