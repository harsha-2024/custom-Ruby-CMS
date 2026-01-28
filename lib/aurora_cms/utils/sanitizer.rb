# frozen_string_literal: true

module AuroraCMS
  module Utils
    module Sanitizer
      def self.strip_html(text)
        text.to_s.gsub(/<[^>]*>/, '')
      end
    end
  end
end
