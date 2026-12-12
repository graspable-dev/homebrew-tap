cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.22.0"
  sha256 arm:   "598ac18747176ac3779f8fcea34036abefed1a460a7bdca5a6909b8ff137b969",
         intel: "84d9f2e52d8f4d2930ea4dcc8b462f45cf8af8692da1687e79c0744e7a19f89d"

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
