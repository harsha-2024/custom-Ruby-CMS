# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class AuditService
        def initialize(repo:)
          @repo = repo
        end
        def record(actor_id:, action:, target_type:, target_id:, metadata: {})
          @repo.add(Entities::AuditLog.new(id: Utils::UUID.v4, actor_id: actor_id, action: action, target_type: target_type, target_id: target_id, metadata: metadata))
        end
        def all
          @repo.all
        end
      end
    end
  end
end
