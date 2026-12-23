# frozen_string_literal: true

cask "vphone-skills" do
  version "3.3.1"
  sha256 "9de259a25ffe5a03bdf123c8ab4d6a6cf79e6c67e400419cf220f7e77fbe3bfa"

  url "https://github.com/Lakr233/vphone-cli/releases/download/#{version}/vphone-skills-#{version}.zip"
  name "vphone-skills"
  desc "Agent skill for driving vphone"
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

  binary "vphone-guest-control", target: "#{Dir.home}/.claude/skills/vphone-guest-control"
  binary "vphone-guest-control", target: "#{Dir.home}/.codex/skills/vphone-guest-control"
end
