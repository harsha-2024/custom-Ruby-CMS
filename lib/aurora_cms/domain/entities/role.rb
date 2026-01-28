# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class Role
        attr_accessor :id, :name, :permissions # permissions: { content_type_api_name => [:create, :update, :publish, ...] }
        def initialize(id:, name:, permissions: {})
          @id = id
          @name = name
          @permissions = permissions
        end
      end
    end
  end
end
