#!/usr/bin/env ruby
#
# Keep the tag and category archive pages that jekyll-archives generates
# out of sitemap.xml. They carry a noindex meta tag (see
# _includes/metadata-hook.html), and listing noindex pages in the sitemap
# sends Google mixed signals.
#
# jekyll-archives runs at normal priority and jekyll-sitemap at lowest, so a
# :low generator sees the archive pages before the sitemap is built.

module Geekho
  class SitemapExcludeArchives < Jekyll::Generator
    safe true
    priority :low

    def generate(site)
      site.pages.each do |page|
        next unless page.url.start_with?('/tags/', '/categories/')

        page.data['sitemap'] = false
      end
    end
  end
end
