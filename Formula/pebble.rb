class Pebble < Formula
  desc "Pebble Programming Language"
  homepage "https://github.com/pebble-lang/pebble"

  version "0.0.2"

  on_linux do
    on_intel do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-linux-x86_64.tar.gz"
      sha256 "2cfdaf642037bbd20007a11dffc217804c9385d4454f0feb2dfbc548adb2f516"
    end
  end


  on_macos do
    on_arm do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-macos-arm64.tar.gz"
      sha256 "9132a0ec653ebea4757d648b7555dd3885e43789c9c6f0cbd4fb34ad2ef95cf0"
    end

    on_intel do
      url "https://github.com/pebble-lang/pebble/releases/download/v#{version}/peb-#{version}-macos-x86_64.tar.gz"
      sha256 "29240d465bb6f5dfaba182d5d523d406c27933e50921f02e734031afdaac7c62"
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
