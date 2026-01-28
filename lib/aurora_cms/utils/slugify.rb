# frozen_string_literal: true

module AuroraCMS
  module Utils
    module Slugify
      def self.slug(text)
        text.to_s.downcase.gsub(/[^a-z0-9]+/, '-').gsub(/^-|-$/, '')
      end
    end
  end
end
