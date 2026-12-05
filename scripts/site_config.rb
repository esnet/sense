# frozen_string_literal: true

# The origin and base path the site is built for, shared by the validators. JEKYLL_BASEURL overrides the
# configured baseurl, as it does for the build in the Rakefile.
require "yaml"

module SiteConfig
  CONFIG = YAML.safe_load_file(File.expand_path("../_config.yml", __dir__))
  env_base = ENV["JEKYLL_BASEURL"].to_s.strip
  BASE = (env_base.empty? ? CONFIG.fetch("baseurl", "").to_s : env_base).chomp("/")
  ORIGIN = "#{CONFIG.fetch('url').chomp('/')}#{BASE}"

  # The path under _site for a URL path that includes the base path, or nil when the URL is outside the site.
  def self.site_path(url_path)
    return url_path if BASE.empty?
    return nil unless url_path == BASE || url_path.start_with?("#{BASE}/")

    url_path.delete_prefix(BASE)
  end
end
