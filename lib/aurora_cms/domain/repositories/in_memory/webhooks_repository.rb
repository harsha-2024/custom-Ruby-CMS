# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class WebhooksRepository
          def initialize
            @by_event = Hash.new { |h, k| h[k] = [] }
          end
          def subscribe(webhook)
            @by_event[webhook.event] << webhook
          end
          def for_event(event)
            @by_event[event]
          end
        end
      end
    end
  end
end
