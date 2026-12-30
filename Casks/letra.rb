cask "letra" do
  version "1.0.3"
  sha256 "aa6d3b640c3d674fa1a84df6cbcf1a193deee7adb6ef8d96a36290d961093441"

  url "https://s.electerious.com/letra/v#{version}.zip"
  name "Letra"
  desc "Script launcher"
  homepage "https://electerious.com/"

  livecheck do
    url "https://s.electerious.com/letra/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :golden_gate

  app "Letra.app"
end
