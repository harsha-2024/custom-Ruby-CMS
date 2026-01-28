# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class SchedulingService
        def initialize(entries_repo:, publishing_svc:)
          @entries = entries_repo
          @publishing = publishing_svc
        end
        def schedule_publish(entry_id:, at:, actor_id:)
          e = @entries.find(entry_id) or raise AuroraCMS::NotFound, 'entry not found'
          e.publish_at = at
          @entries.update(e)
          { ok: true }
        end
        def schedule_unpublish(entry_id:, at:, actor_id:)
          e = @entries.find(entry_id) or raise AuroraCMS::NotFound, 'entry not found'
          e.unpublish_at = at
          @entries.update(e)
          { ok: true }
        end
        # Polling tick to be run by a scheduler/worker
        def tick!(now: Time.now, actor_id: 'system')
          @entries.all.each do |e|
            if e.publish_at && e.publish_at <= now && e.state != :published
              @publishing.publish!(entry: e, actor_id: actor_id)
              e.publish_at = nil
              @entries.update(e)
            end
            if e.unpublish_at && e.unpublish_at <= now && e.state == :published
              @publishing.unpublish!(entry: e, actor_id: actor_id)
              e.unpublish_at = nil
              @entries.update(e)
            end
          end
        end
      end
    end
  end
end
