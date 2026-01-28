# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class EntriesRepository
          def initialize
            @by_id = {}
            @versions = {}
          end
          def create(entry)
            @by_id[entry.id] = entry
          end
          def update(entry)
            @by_id[entry.id] = entry
          end
          def find(id)
            @by_id[id]
          end
          def find_by_slug(content_type, locale, slug)
            @by_id.values.find { |e| e.content_type == content_type && e.locale == locale && e.slug == slug }
          end
          def for_content(content_id)
            @by_id.values.select { |e| e.content_id == content_id }
          end
          def all
            @by_id.values
          end
          def create_version(version)
            @versions[version.entry_id] ||= []
            @versions[version.entry_id] << version
          end
          def versions_for(entry_id)
            @versions[entry_id] || []
          end
        end
      end
    end
  end
end
