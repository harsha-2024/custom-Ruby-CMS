# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Storage
      class Adapter
        def upload(io:, filename:, content_type:)
          raise NotImplementedError
        end
      end
    end
  end
end
