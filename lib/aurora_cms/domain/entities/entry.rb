# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class Entry
        attr_accessor :id, :content_type, :content_id, :locale, :slug, :data, :state, :version, :publish_at, :unpublish_at, :created_by, :updated_by, :published_at
        def initialize(id:, content_type:, locale: 'en', slug:, data: {}, state: :draft, content_id: nil, version: 0, publish_at: nil, unpublish_at: nil, created_by: nil, updated_by: nil, published_at: nil)
          @id = id
          @content_type = content_type # api_name
          @content_id = content_id || AuroraCMS::Utils::UUID.v4 # logical group across locales
          @locale = locale
          @slug = slug
          @data = data
          @state = state
          @version = version
          @publish_at = publish_at
          @unpublish_at = unpublish_at
          @created_by = created_by
          @updated_by = updated_by
          @published_at = published_at
        end
      end

      class Version
        attr_accessor :id, :entry_id, :number, :data_snapshot, :created_at
        def initialize(id:, entry_id:, number:, data_snapshot:)
          @id = id
          @entry_id = entry_id
          @number = number
          @data_snapshot = data_snapshot
          @created_at = Time.now
        end
      end
    end
  end
end
