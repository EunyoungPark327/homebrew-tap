class GcpContextSwitcher < Formula
  include Language::Python::Virtualenv

  desc "Fast GCP account/project/GKE cluster switching tool with interactive TUI"
  homepage "https://github.com/EunyoungPark327/gcp-context-switcher"
  url "https://github.com/EunyoungPark327/gcp-context-switcher/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "20de9baecfeb4c21e71ba67f59f103afa964c72f1fe4a0ad71190e774d6e4d06"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "Context Switcher", shell_output("#{bin}/gcp-switcher --help")
  end
end
