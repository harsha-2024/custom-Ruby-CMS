# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class User
        attr_accessor :id, :email, :name, :role_id
        def initialize(id:, email:, name:, role_id:)
          @id = id
          @email = email
          @name = name
          @role_id = role_id
        end
      end
    end
  end
end
