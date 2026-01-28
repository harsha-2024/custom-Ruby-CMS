# frozen_string_literal: true

require 'fileutils'

module AuroraCMS
  module Adapters
    module Storage
      class LocalAdapter < Adapter
        def initialize(root: './storage')
          @root = root
          FileUtils.mkdir_p(@root)
        end
        def upload(io:, filename:, content_type:)
          id = AuroraCMS::Utils::UUID.v4
          path = File.join(@root, id + '_' + filename)
          File.open(path, 'wb') { |f| f.write(io.read) }
          {
            id: id,
            url: path,
            filename: filename,
            content_type: content_type,
            size_bytes: File.size(path)
          }
        end
      end
    end
  end
end
