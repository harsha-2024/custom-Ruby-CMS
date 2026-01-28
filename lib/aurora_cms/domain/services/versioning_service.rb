# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class VersioningService
        def initialize(entries_repo:)
          @entries = entries_repo
        end
        def snapshot!(entry)
          v = Entities::Version.new(id: Utils::UUID.v4, entry_id: entry.id, number: entry.version, data_snapshot: Marshal.load(Marshal.dump(entry.data)))
          @entries.create_version(v)
          v
        end
      end
    end
  end
end
