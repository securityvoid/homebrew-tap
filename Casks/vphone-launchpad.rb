# frozen_string_literal: true

cask "vphone-launchpad" do
  version "3.4.0"
  sha256 "1b240f7bd6d5eb2b1ebef521d97f4a996f992fe33657fbe91f3642fa1f4402cd"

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
