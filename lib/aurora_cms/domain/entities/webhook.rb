# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Entities
      class Webhook
        attr_accessor :id, :event, :target_url, :secret
        def initialize(id:, event:, target_url:, secret: nil)
          @id = id
          @event = event # e.g., 'entry.published'
          @target_url = target_url
          @secret = secret
        end
      end
    end
  end
end
