cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.21.7"
  sha256 arm:   "91ab35ea0333295ecef176572e1c05de5ab3a0bac19695bb7e14cc4b58611e2c",
         intel: "1ccf8ea6570b3bab7102a2b83f4b67ee9b742838022e2a13df07e6437b9906c1"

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
