# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class AuditLog
        attr_accessor :id, :actor_id, :action, :target_type, :target_id, :metadata, :created_at
        def initialize(id:, actor_id:, action:, target_type:, target_id:, metadata: {})
          @id = id
          @actor_id = actor_id
          @action = action
          @target_type = target_type
          @target_id = target_id
          @metadata = metadata
          @created_at = Time.now
        end
      end
    end
  end
end
