# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class UsersRepository
          def initialize
            @by_id = {}
            @roles = {}
          end
          def upsert_user(user); @by_id[user.id] = user; end
          def find_user(id); @by_id[id]; end
          def upsert_role(role); @roles[role.id] = role; end
          def find_role(id); @roles[id]; end
        end
      end
    end
  end
end
