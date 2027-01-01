cask "mu-portal" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.2.0"
  sha256 arm:          "e452b1998d3e8a6d4b671a35fd3a84ccac72c1370d95bef04bd585730c3e7485",
         arm64_linux:  "64490b3e27594a00dcd0d09dacf861a98919f1114a3093110b76bba19e887e05",
         x86_64_linux: "d8072d8f271c388394dac1907571b40c9bdec3c38a95a0dc00c68d57bf91fcc6"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/mu-portal/mu-portal/releases/download/v#{version}/mu-portal-#{arch}-#{os}.tar.gz"
  name "mu-portal"
  desc "Server and terminal client for MUSH games"
  homepage "https://github.com/mu-portal/mu-portal"

  binary "mu-portal-#{arch}-#{os}/mu"

  caveats do
    if (HOMEBREW_PREFIX/"opt/mu").exist?
      <<~EOS
        The formula mu, a mail tool, has a command with the same name. To use this mu, run:
          brew unlink mu && brew link --cask mu-portal
      EOS
    end
  end
end
