# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Repositories
      module InMemory
        class AuditLogsRepository
          def initialize
            @logs = []
          end
          def add(log)
            @logs << log
          end
          def all
            @logs
          end
        end
      end
    end
  end
end
