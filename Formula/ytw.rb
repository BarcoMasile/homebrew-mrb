class Ytw < Formula
  include Language::Python::Virtualenv

  desc "Wrapper for yt-dlp with recursive deduplication, JSON output, and tmux queue"
  homepage "https://github.com/BarcoMasile/ytw"
  url "https://files.pythonhosted.org/packages/f8/b3/d944bb3e9ab8bfa03fa04ffdab49749e4ded04a20427563a05f10533d230/ytw-0.3.0.tar.gz"
  sha256 "ce3992a4fa01d5d20fb286afca5d357d0f0fc732e2f045ce13440ec96da2773e"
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
