# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class MediaService
        def initialize(repo:, storage_adapter:)
          @repo = repo
          @storage = storage_adapter
        end

        def upload(io:, filename:, content_type:, metadata: {})
          data = @storage.upload(io: io, filename: filename, content_type: content_type)
          asset = Entities::Asset.new(id: data[:id], filename: data[:filename], content_type: data[:content_type], size_bytes: data[:size_bytes], url: data[:url], metadata: metadata)
          @repo.create(asset)
          asset
        end

        def find(id)
          @repo.find(id)
        end
      end
    end
  end
end
