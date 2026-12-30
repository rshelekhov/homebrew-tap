# Generated from rshelekhov/lazymake/packaging/lazymake.rb.erb
class Lazymake < Formula
  desc "Inspect Makefiles from the command line and run targets in a terminal UI"
  homepage "https://github.com/rshelekhov/lazymake"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rshelekhov/lazymake/releases/download/v0.6.0/lazymake_0.6.0_Darwin_arm64.tar.gz"
      sha256 "ca0601242c24e30e31954a957416f50d38e06cb9cbb63bb5f458635b37890fed"
    end
    on_intel do
      url "https://github.com/rshelekhov/lazymake/releases/download/v0.6.0/lazymake_0.6.0_Darwin_x86_64.tar.gz"
      sha256 "2e85d1dffda4e3872960d093489b22d33756cf728dc58f6d7fd03ebe04aed1a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rshelekhov/lazymake/releases/download/v0.6.0/lazymake_0.6.0_Linux_arm64.tar.gz"
      sha256 "9be6ecc01e7a0d884d54a19ac1aa641b862fb3d05a227cec8641e1df8deb089c"
    end
    on_intel do
      url "https://github.com/rshelekhov/lazymake/releases/download/v0.6.0/lazymake_0.6.0_Linux_x86_64.tar.gz"
      sha256 "22033a4251b2d948b016dd995df0efd780eac64818f3c10b6e50357268c6efc1"
    end
  end

  def install
    bin.install "lazymake"
  end

  test do
    assert_equal "lazymake version #{version}", shell_output("#{bin}/lazymake --version").strip
  end
end
