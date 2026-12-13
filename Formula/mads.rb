# MADS V5 CLI Tool Homebrew Formula
# url/version/sha256 are updated by scripts/release.sh — do not edit by hand.
class Mads < Formula
  desc "Command-line tool for building modular MADS V5 applications"
  homepage "https://mads.sivicom.cat/"
  url "https://github.com/sivicomeng/homebrew-mads/releases/download/v6.0.0-b20261213/mads-6.0.0-b20261213.zip"
  version "6.0.0-b20261213"
  sha256 "216d86d142afb067f9e42b81a10b594a6155cc04f88918a66128efcf5a67da02"
  license "BSD-3-Clause"

  # Since 6.0 the jars need Java 21 or later; Homebrew's openjdk is the latest release.
  depends_on "openjdk"

  def install
    libexec.install "bin"
    (bin/"mads").write_env_script libexec/"bin/mads",
      JAVA_HOME_MADS: formula_opt_prefix("openjdk")
  end

  test do
    # mads rewrites bin/internal/version.txt on every run, and fails if user.home does
    # not exist; the test sandbox forbids the former and breaks the latter.
    cp_r libexec/"bin", testpath
    ENV["JAVA_HOME_MADS"] = formula_opt_prefix("openjdk")
    ENV["_JAVA_OPTIONS"] = "-Duser.home=#{testpath}"
    assert_match "MADS V5 tool version", shell_output("#{testpath}/bin/mads --version")
  end
end
