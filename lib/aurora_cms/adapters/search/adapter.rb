# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Search
      class Adapter
        def index(document:); raise NotImplementedError; end
        def query(q:); raise NotImplementedError; end
      end
    end
  end
end
