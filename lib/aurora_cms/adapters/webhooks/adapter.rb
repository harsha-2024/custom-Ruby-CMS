# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Webhooks
      class Adapter
        def post(url:, payload:, headers: {})
          raise NotImplementedError
        end
      end
    end
  end
end
