# frozen_string_literal: true

module AuroraCMS
  module Types
    ENTRY_STATES = %i[draft in_review published archived].freeze
    FIELD_TYPES = %i[string text markdown integer float boolean date json asset list].freeze
    PERMISSIONS = %i[create update publish unpublish delete].freeze
  end
end
