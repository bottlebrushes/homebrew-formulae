class Yabai < Formula
  desc "Tiling window manager for macOS (bottlebrushes fork with macOS 27 fixes)"
  homepage "https://github.com/bottlebrushes/yabai"
  url "https://github.com/bottlebrushes/yabai/releases/download/v7.1.25-bb.4/yabai-v7.1.25-bb.4.tar.gz"
  version "7.1.25-bb.4"
  sha256 "1a352b7176b1280984e3ae5ce0eb70c31cf26fd6d5f77f54a472bd7b36f0bae5"
  head "https://github.com/bottlebrushes/yabai.git", branch: "master"

  depends_on macos: :big_sur

  def install
    if build.head?
      system "make", "-j1", "app", "SIGN_IDENTITY=-"
    end

    prefix.install "#{buildpath}/bin/yabai.app"
    bin.install_symlink prefix/"yabai.app/Contents/MacOS/yabai"
    (pkgshare/"examples").install "#{buildpath}/examples/yabairc"
    (pkgshare/"examples").install "#{buildpath}/examples/skhdrc"
    man1.install "#{buildpath}/doc/yabai.1"
  end

  def caveats
    <<~EOS
      Start yabai as a launchd service:
        yabai --start-service

      Release builds are an app signed with the same identity, so macOS keeps
      the Accessibility approval across upgrades. HEAD builds are signed ad hoc
      and need approving again after each build.
    EOS
  end

  test do
    assert_match "yabai-v", shell_output("#{bin}/yabai --version")
  end
end
