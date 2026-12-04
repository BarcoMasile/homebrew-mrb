class Ytw < Formula
  include Language::Python::Virtualenv

  desc "Wrapper for yt-dlp with recursive deduplication, JSON output, and tmux queue"
  homepage "https://github.com/BarcoMasile/ytw"
  url "https://files.pythonhosted.org/packages/42/a9/92106e3625d98d1b19a4f06665d7e27f3dcf755f1fda041d9c21b94984bc/ytw-0.1.0.tar.gz"
  sha256 "7cdb92be1e40c5c8df60049a002a19f3704927d2099bb2f3c5e426b9999ae666"
  license "MIT"
  head "https://github.com/BarcoMasile/ytw.git", branch: "main"

  depends_on "python@3.12"
  depends_on "tmux"
  depends_on "yt-dlp"

  resource "PyYAML" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "Usage: ytw", shell_output("#{bin}/ytw --help")
  end
end
