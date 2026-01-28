# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class SearchService
        def initialize(adapter:)
          @adapter = adapter
        end
        def index_entry(entry)
          doc = { id: entry.id, title: entry.data['title'] || entry.slug, body: entry.data['body'] || '', tags: (entry.data['tags'] || []).join(' '), locale: entry.locale, content_type: entry.content_type }
          @adapter.index(document: doc)
        end
        def query(q:)
          @adapter.query(q: q)
        end
      end
    end
  end
end
