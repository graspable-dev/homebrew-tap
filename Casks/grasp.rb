cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.22.1"
  sha256 arm:   "f99cbd7db882dee94e9306e66396b0bbb678a7cafad2ad4f704cfcffef80ad70",
         intel: "643b93a3f619405b1c70d50febf18c2328bb1f052a2a0a53a636c782e5cc7bb2"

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
