# frozen_string_literal: true

require 'logger'
require 'erb'
require 'time'

require_relative 'aurora_cms/version'
require_relative 'aurora_cms/errors'
require_relative 'aurora_cms/logger'
require_relative 'aurora_cms/configuration'
require_relative 'aurora_cms/types'

# Utils
require_relative 'aurora_cms/utils/uuid'
require_relative 'aurora_cms/utils/slugify'
require_relative 'aurora_cms/utils/sanitizer'

# Value Objects
require_relative 'aurora_cms/domain/value_objects/slug'
require_relative 'aurora_cms/domain/value_objects/locale'

# Entities
require_relative 'aurora_cms/domain/entities/content_type'
require_relative 'aurora_cms/domain/entities/entry'
require_relative 'aurora_cms/domain/entities/asset'
require_relative 'aurora_cms/domain/entities/user'
require_relative 'aurora_cms/domain/entities/role'
require_relative 'aurora_cms/domain/entities/webhook'
require_relative 'aurora_cms/domain/entities/audit_log'

# Repositories (in-memory)
require_relative 'aurora_cms/domain/repositories/in_memory/content_types_repository'
require_relative 'aurora_cms/domain/repositories/in_memory/entries_repository'
require_relative 'aurora_cms/domain/repositories/in_memory/assets_repository'
require_relative 'aurora_cms/domain/repositories/in_memory/users_repository'
require_relative 'aurora_cms/domain/repositories/in_memory/webhooks_repository'
require_relative 'aurora_cms/domain/repositories/in_memory/audit_logs_repository'

# Services
require_relative 'aurora_cms/domain/services/authz_service'
require_relative 'aurora_cms/domain/services/content_type_service'
require_relative 'aurora_cms/domain/services/entry_service'
require_relative 'aurora_cms/domain/services/versioning_service'
require_relative 'aurora_cms/domain/services/publishing_service'
require_relative 'aurora_cms/domain/services/media_service'
require_relative 'aurora_cms/domain/services/search_service'
require_relative 'aurora_cms/domain/services/render_service'
require_relative 'aurora_cms/domain/services/scheduling_service'
require_relative 'aurora_cms/domain/services/audit_service'

# Adapters
require_relative 'aurora_cms/adapters/render/erb_renderer'
require_relative 'aurora_cms/adapters/search/adapter'
require_relative 'aurora_cms/adapters/search/test_adapter'
require_relative 'aurora_cms/adapters/storage/adapter'
require_relative 'aurora_cms/adapters/storage/local_adapter'
require_relative 'aurora_cms/adapters/webhooks/adapter'
require_relative 'aurora_cms/adapters/webhooks/test_adapter'

module AuroraCMS
  class << self
    def configure
      yield configuration
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def logger
      configuration.logger
    end
  end
end
