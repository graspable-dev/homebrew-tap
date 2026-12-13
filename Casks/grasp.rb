cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.23.1"
  sha256 arm:   "ccb493a0fb59693b878199426012346d45be365e160903249c96dda9d18f59db",
         intel: "e8821e54edab672c8163a816d37722f62ccd8df2e213d857bbb97c896e96ede3"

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
