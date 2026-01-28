# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class RenderService
        def initialize(renderer:)
          @renderer = renderer
          @cache = {}
          @ttl = 30 # seconds
        end
        def render(entry:, template:)
          key = "#{entry.id}:#{template.object_id}:#{entry.locale}"
          cached = @cache[key]
          if cached && (Time.now - cached[:at] < @ttl)
            return cached[:html]
          end
          assigns = { entry: entry.data, meta: { slug: entry.slug, locale: entry.locale, content_type: entry.content_type, version: entry.version } }
          html = @renderer.render(template_str: template, assigns: assigns)
          @cache[key] = { html: html, at: Time.now }
          html
        end
      end
    end
  end
end
