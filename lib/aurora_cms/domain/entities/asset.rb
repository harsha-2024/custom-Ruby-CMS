# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class Asset
        attr_accessor :id, :filename, :content_type, :size_bytes, :url, :metadata
        def initialize(id:, filename:, content_type:, size_bytes:, url:, metadata: {})
          @id = id
          @filename = filename
          @content_type = content_type
          @size_bytes = size_bytes
          @url = url
          @metadata = metadata
        end
      end
    end
  end
end
