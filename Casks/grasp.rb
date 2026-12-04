cask "grasp" do
  arch arm: "arm64", intel: "x64"

  version "0.21.8"
  sha256 arm:   "e216d16eea3a99e7733d1c502b13693e5b69f4945d8ec0b256bb10cf552cc13a",
         intel: "c165f58b35632cb5544aef1514d1055eb70e95d6c12253e1d98e8295d0cfa883"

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
