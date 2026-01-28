class Pebble < Formula
  desc "Pebble Programming Language"
  homepage "https://github.com/pebble-lang/pebble"

  version "0.0.1"

  on_macos do
    on_arm do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-macos-arm64.tar.gz"
      sha256 "a1cbe25959c579c2853db896462508d08e37cf6537913bcb0883b61bcf0909e1"
    end

    on_intel do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-macos-x86_64.tar.gz"
      sha256 "43fbd36d42b4bb9b23c9dcf8f4fa7fa7cd1af47f42f280b118c7b7a9a664dbe0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-linux-x86_64.tar.gz"
      sha256 "04d459198635eaa1bc999f431c4d1ab4911db2738a3ae923e5475b7e0bd58fe3"
    end
  end

def install
    os = OS.mac? ? "macos" : "linux"

    arch = Hardware::CPU.arm? ? (OS.mac? ? "arm64" : "aarch64") : "x86_64"

    bin.install "peb-#{os}-#{arch}" => "peb"
  end

  #test do
    # verify the version of the binary
  #  assert_match "peb v#{version}", shell_output("#{bin}/peb help")
  #end
end
