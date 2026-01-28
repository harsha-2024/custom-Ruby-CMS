# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class ContentType
        Field = Struct.new(:name, :type, :required, :validations, keyword_init: true)
        attr_accessor :id, :name, :api_name, :fields, :timestamps
        def initialize(id:, name:, api_name:, fields: [])
          @id = id
          @name = name
          @api_name = api_name # e.g., 'blog_post'
          @fields = fields # array of Field
          @timestamps = Time.now
        end
      end
    end
  end
end
