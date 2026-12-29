# MADS V5 CLI Tool Homebrew Formula
# url/version/sha256 are updated by scripts/release.sh — do not edit by hand.
class Mads < Formula
  desc "Command-line tool for building modular MADS V5 applications"
  homepage "https://mads.sivicom.cat/"
  url "https://github.com/sivicomeng/homebrew-mads/releases/download/v6.0.0-b20261229a/mads-6.0.0-b20261229a.zip"
  version "6.0.0-b20261229a"
  sha256 "4766aae0a86606bbc8815481e070bb2d75ff43a3c4ac74a2805f2074f2c1ce0a"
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
