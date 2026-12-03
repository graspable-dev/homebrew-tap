cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.21.6"
  sha256 arm:   "748a2e96cba7a0fc0fcf371dbaa6b65d7e150629aa476607226a5b8f36f76df6",
         intel: "ccd41b8ac2e9e2f36c9265905b1b6067761651cd6f4269c998f3392f31d94112"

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
