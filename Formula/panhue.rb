class Panhue < Formula
  desc "Color and title for every Ghostty pane"
  homepage "https://github.com/maerory/panhue"
  url "https://github.com/maerory/panhue/releases/download/v0.2.1/panhue-0.2.1.zip"
  sha256 "16e2f5e9d449f901664a6be7c4c87de0794780af8868ffd0a338dc1ca3a9c369"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "install", "panhue", "core", "ai", "rules", "README.md", "PRIVACY.md"
    bin.install_symlink libexec/"panhue"
  end

  def caveats
    <<~EOS
      Homebrew has only put the panhue command on your PATH. To set up Panhue,
      or to finish an upgrade, run:
        panhue install
      To remove it, run this before brew uninstall:
        panhue uninstall
    EOS
  end

  test do
    assert_match "panhue uninstall", shell_output("#{bin}/panhue help")
  end
end
