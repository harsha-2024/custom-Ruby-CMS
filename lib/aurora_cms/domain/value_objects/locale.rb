# frozen_string_literal: true

module AuroraCMS
  module Domain
    module ValueObjects
      class Locale
        attr_reader :value
        def initialize(value)
          raise ArgumentError, 'invalid locale' unless value && value.to_s.match(/\A[a-z]{2}(-[A-Z]{2})?\z/)
          @value = value
        end
        def to_s = @value
      end
    end
  end
end
