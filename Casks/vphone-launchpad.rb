# frozen_string_literal: true

cask "vphone-launchpad" do
  version "2.19.0"
  sha256 "b6624e88c729f5745e799811aa28ac107c0233e8f4863da29d01feaf59512ea5"

  url "https://github.com/Lakr233/vphone-cli/releases/download/#{version}/vphone-launchpad-#{version}-notarized.zip"
  name "vphone-launchpad"
  desc "Launchpad for the vphone virtual iPhone"
  homepage "https://github.com/Lakr233/vphone-cli"

  livecheck do
    url :url
    strategy :github_releases do |json|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        tag = release["tag_name"]
        names = release["assets"]&.map { |asset| asset["name"] } || []
        wanted = ["vphone-launchpad-#{tag}-notarized.zip", "vphone-skills-#{tag}.zip"]
        next unless (wanted - names).empty?

        tag
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "vphone-launchpad.app"
  binary "#{appdir}/vphone-launchpad.app/Contents/MacOS/vphone-launchpad-cli"

  uninstall quit: "com.vphone.launchpad"

  caveats <<~EOS
    Open Launchpad once to complete Host Setup, then run:
      vphone-launchpad-cli bundle install-release #{version}

    The vphone-guest-control agent skill is a separate, optional cask:
      brew install --cask securityvoid/tap/vphone-skills
  EOS
end
