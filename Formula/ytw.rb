class Ytw < Formula
  include Language::Python::Virtualenv

  desc "Wrapper for yt-dlp with recursive deduplication, JSON output, and tmux queue"
  homepage "https://github.com/BarcoMasile/ytw"
  url "https://files.pythonhosted.org/packages/99/74/8e91f6cc10a4d1bb718942168948b4e17afe798c01d76bbad1213cf90e6a/ytw-0.2.0.tar.gz"
  sha256 "3a81aa11b141031acf1da4734759b66179bf55129052844970a66340dee6b85b"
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
