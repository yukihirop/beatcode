# The version and sha256 lines are rewritten by scripts/release.sh in the source repo.
class Beatcode < Formula
  desc "Rhythm game for the terminal where the notes are the tokens of real source code"
  homepage "https://beatcode.run"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/yukihirop/beatcode/releases/download/v#{version}/beatcode-aarch64-apple-darwin.tar.gz"
      sha256 "bcd4571cf4eaed86b8147847390b33f2e1252b320bcd9beddfc74718dbbab7c6"
    end
    on_intel do
      url "https://github.com/yukihirop/beatcode/releases/download/v#{version}/beatcode-x86_64-apple-darwin.tar.gz"
      sha256 "971d3a9c911a6d447af1a08efc0b540c1a7db17d047b945b9665d8d22849d24a"
    end
  end

  depends_on :macos

  def install
    bin.install "beatcode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beatcode --version")
  end
end
