class Yabai < Formula
  desc "Tiling window manager for macOS (bottlebrushes fork with macOS 27 fixes)"
  homepage "https://github.com/bottlebrushes/yabai"
  url "https://github.com/bottlebrushes/yabai/releases/download/v0.0.0-bb.0/yabai-v0.0.0-bb.0.tar.gz"
  version "0.0.0-bb.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  head "https://github.com/bottlebrushes/yabai.git", branch: "master"

  depends_on macos: :big_sur

  def install
    if build.head?
      system "make", "-j1", "install"
      system "codesign", "-fs", "-", "#{buildpath}/bin/yabai"
    end

    bin.install "#{buildpath}/bin/yabai"
    (pkgshare/"examples").install "#{buildpath}/examples/yabairc"
    (pkgshare/"examples").install "#{buildpath}/examples/skhdrc"
    man1.install "#{buildpath}/doc/yabai.1"
  end

  def caveats
    <<~EOS
      Start yabai as a launchd service:
        yabai --start-service

      Release builds are signed with the same identity, so macOS keeps the
      Accessibility approval across upgrades. HEAD builds are signed ad hoc and
      need approving again after each build.
    EOS
  end

  test do
    assert_match "yabai-v", shell_output("#{bin}/yabai --version")
  end
end
