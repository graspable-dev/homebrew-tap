cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.25.0"
  sha256 arm:   "045ccce794a01cbd0ae0d466239bf1e0dcc7f3516a7690fa183383ec8b55702a",
         intel: "08786e2df0e56a9c7dfc65c91f94d62188b7099e8bdc93b0e71c7ed78628baa9"

  url "https://downloads.graspable.dev/releases/#{version}/grasp-#{version}-darwin-#{arch}.tar.gz",
      verified: "downloads.graspable.dev/"
  name "grasp"
  desc "Build WebXR and 3D projects with Graspable from the command-line"
  homepage "https://graspable.dev/docs/cli"

  livecheck do
    url "https://downloads.graspable.dev/grasp/latest.txt"
    regex(/\A(\d+(?:\.\d+)+)$/i)
  end

  binary "grasp/grasp"

  zap trash: "~/.graspable/cli"
end
