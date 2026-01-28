# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Webhooks
      class TestAdapter < Adapter
        attr_reader :events
        def initialize
          @events = []
        end
        def post(url:, payload:, headers: {})
          @events << { url: url, payload: payload, headers: headers, at: Time.now }
          AuroraCMS.logger.info("webhook[test] -> #{url} event=#{payload[:event]}")
          true
        end
      end
    end
  end
end
