# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Search
      class TestAdapter < Adapter
        def initialize
          @docs = []
        end
        def index(document:)
          @docs.reject! { |d| d[:id] == document[:id] }
          @docs << document
          true
        end
        def query(q:)
          qd = q.to_s.downcase
          @docs.select { |d| [d[:title], d[:body], d[:tags]].compact.join(' ').downcase.include?(qd) }
        end
      end
    end
  end
end
