# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class ContentTypesRepository
          def initialize
            @by_api_name = {}
          end
          def upsert(ct)
            @by_api_name[ct.api_name] = ct
          end
          def find(api_name)
            @by_api_name[api_name]
          end
          def all
            @by_api_name.values
          end
        end
      end
    end
  end
end
