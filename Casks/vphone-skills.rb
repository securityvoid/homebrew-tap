# frozen_string_literal: true

cask "vphone-skills" do
  version "2.19.0"
  sha256 "6b9a8e43cfcd4fcdbee368e2ca8c472bf2ccf41398aa4cfafd49b3e3bee6b418"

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
