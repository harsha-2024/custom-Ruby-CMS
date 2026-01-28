# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class AssetsRepository
          def initialize
            @by_id = {}
          end
          def create(asset); @by_id[asset.id] = asset; end
          def update(asset); @by_id[asset.id] = asset; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
          def delete(id); @by_id.delete(id); end
        end
      end
    end
  end
end
