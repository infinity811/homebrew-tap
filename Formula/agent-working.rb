class AgentWorking < Formula
  include Language::Python::Virtualenv

  desc "A minimal terminal screensaver for when AI agents are working"
  homepage "https://github.com/infinity811/agent-working"
  url "https://github.com/infinity811/agent-working/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "95c1bb765d66b511fed36ccebbd050ed57eb392975eed1982f903e3e2a06d6b1"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
    system libexec/"bin/pip", "install", "."
    bin.install_symlink libexec/"bin/agent-working"
  end

  test do
    system "true"
  end
end
