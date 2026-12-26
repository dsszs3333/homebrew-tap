class Invocra < Formula
  desc "Terminal dashboard for GitLab CI/CD pipelines"
  homepage "https://github.com/dsszs3333/invocra"
  url "https://github.com/dsszs3333/invocra/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "cd3643828cd481a64abb7f2a5f2d3c1fbbb853d53b1c40cf9fc7d066c5a62037"
  license "MIT"

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/app")
  end

  test do
    assert_match "Invocra", shell_output("#{bin}/invocra --help")
    assert_match "invocra #{version}", shell_output("#{bin}/invocra --version")
    assert_match "MCP", shell_output("#{bin}/invocra mcp --help")
    assert_match "--project-id", shell_output("#{bin}/invocra release detect --help")
    config_file = testpath/".config/invocra/projects.toml"
    assert_equal config_file.to_s, shell_output("#{bin}/invocra config path").strip
    assert_path_exists config_file
    assert_match 'url = "https://gitlab.com"', config_file.read
  end
end
