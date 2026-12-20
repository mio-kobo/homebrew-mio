class MioCore < Formula
  desc "Programming language with native compilation (core)"
  homepage "https://github.com/mio-kobo/mio"
  url "https://github.com/mio-kobo/mio/releases/download/v2.2.0/mio-2.2.0-darwin-arm64-core.tar.gz"
  version "2.2.0"
  sha256 "352379aefa60f46e8cb1dba4a28543254343ec3c2bd55b24126be08a84af2676"
  license "MIT"
  depends_on arch: :arm64
  depends_on :macos
  conflicts_with "mio", because: "both provide the mio command"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mio"
  end

  test do
    assert_match "2.2.0", shell_output("#{bin}/mio version")
    (testpath/"hello.mio").write 'chant("hello from Mio");'
    system bin/"mio", "build", "hello.mio", "--target=darwin-arm64", "-o", "hello"
    assert_equal "hello from Mio\n", shell_output("./hello")
    (testpath/"math.mio").write 'yobu "kiso/math"; chant(math.abs(-9));'
    assert_match "E_BUNKO_MISSING", shell_output("#{bin}/mio check math.mio 2>&1", 1)
  end
end
