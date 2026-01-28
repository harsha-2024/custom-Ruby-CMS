# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class PublishingService
        def initialize(entries_repo:, webhooks_repo:, versioning_svc:, webhooks_adapter:, audit_svc: nil)
          @entries = entries_repo
          @webhooks = webhooks_repo
          @versioning = versioning_svc
          @webhooks_adapter = webhooks_adapter
          @audit = audit_svc
        end

        def publish!(entry:, actor_id:)
          raise AuroraCMS::WorkflowError, 'only draft/in_review can be published' unless %i[draft in_review].include?(entry.state)
          entry.state = :published
          entry.published_at = Time.now
          entry.version += 1
          @versioning.snapshot!(entry)
          @entries.update(entry)
          fire_webhooks('entry.published', entry)
          @audit&.record(actor_id: actor_id, action: 'entry.publish', target_type: 'entry', target_id: entry.id, metadata: { content_type: entry.content_type, version: entry.version })
          entry
        end

        def unpublish!(entry:, actor_id:)
          raise AuroraCMS::WorkflowError, 'only published can be unpublished' unless entry.state == :published
          entry.state = :draft
          @entries.update(entry)
          fire_webhooks('entry.unpublished', entry)
          @audit&.record(actor_id: actor_id, action: 'entry.unpublish', target_type: 'entry', target_id: entry.id)
          entry
        end

        private
        def fire_webhooks(event, entry)
          @webhooks.for_event(event).each do |wh|
            @webhooks_adapter.post(url: wh.target_url, payload: { event: event, entry_id: entry.id, content_type: entry.content_type, locale: entry.locale, slug: entry.slug })
          end
        end
      end
    end
  end
end
