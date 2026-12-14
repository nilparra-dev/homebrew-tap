class Tonka < Formula
  desc "Track work with TODOs and Git"
  homepage "https://tonka.udyat.dev/"
  version "0.1.0-rc.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nilparra-dev/tonka/releases/download/v#{version}/tonka-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "25f2aeb5634c56ad623b4ee16330bd4cf5193ac4989d276c9d2e678e1e0cfc24"
    end
    on_intel do
      url "https://github.com/nilparra-dev/tonka/releases/download/v#{version}/tonka-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "41da81334a0ead6fe59b05b53e17ef8a981fc465893ee61f17f00ed4e9015201"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nilparra-dev/tonka/releases/download/v#{version}/tonka-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2a8d97a37b13fbfb78081cb5006eb3946d8b7cd8d87526c5b13fd2f6008a510"
    end
    on_intel do
      url "https://github.com/nilparra-dev/tonka/releases/download/v#{version}/tonka-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e31dc7c75eb10bcf079e3bd8f8e58cf366fec918fc2bc84347115d05995456f"
    end
  end

  def install
    bin.install "tonka"
    pkgshare.install "skills"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match "tonka #{version}", shell_output("#{bin}/tonka --version")
    system "git", "init", "-q"
    system bin/"tonka", "init"
    id = shell_output("#{bin}/tonka new 'Test the Homebrew install' --area ci").strip
    assert_match "Test the Homebrew install", shell_output("#{bin}/tonka show #{id}")
    assert_path_exists pkgshare/"skills/tonka/SKILL.md"
  end
end
