# frozen_string_literal: true

module AuroraCMS
  module Domain
    module ValueObjects
      class Slug
        attr_reader :value
        def initialize(text)
          s = AuroraCMS::Utils::Slugify.slug(text)
          raise ArgumentError, 'invalid slug' if s.nil? || s.empty?
          @value = s
        end
        def to_s = @value
      end
    end
  end
end
