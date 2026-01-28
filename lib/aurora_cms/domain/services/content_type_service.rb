# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class ContentTypeService
        def initialize(repo:)
          @repo = repo
        end

        def define_type(name:, api_name:, fields: [])
          ct = Entities::ContentType.new(id: Utils::UUID.v4, name: name, api_name: api_name, fields: fields.map { |f| Entities::ContentType::Field.new(**f) })
          @repo.upsert(ct)
          ct
        end

        def get(api_name)
          @repo.find(api_name)
        end
      end
    end
  end
end
