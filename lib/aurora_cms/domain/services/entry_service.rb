# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class EntryService
        def initialize(entries_repo:, content_types_repo:, users_repo:, authz_svc:, search_svc:, audit_svc: nil)
          @entries = entries_repo
          @ct_repo = content_types_repo
          @users = users_repo
          @authz = authz_svc
          @search = search_svc
          @audit = audit_svc
        end

        def create(content_type:, locale:, slug:, data:, actor_id:)
          @authz.check!(user_id: actor_id, content_type: content_type, action: :create)
          ct = @ct_repo.find(content_type) or raise AuroraCMS::NotFound, 'content type not found'
          validate!(ct, data)
          entry = Entities::Entry.new(id: Utils::UUID.v4, content_type: ct.api_name, locale: locale, slug: slug, data: data, created_by: actor_id)
          @entries.create(entry)
          @search.index_entry(entry)
          @audit&.record(actor_id: actor_id, action: 'entry.create', target_type: 'entry', target_id: entry.id)
          entry
        end

        def update(entry_id:, data:, actor_id:)
          e = @entries.find(entry_id) or raise AuroraCMS::NotFound, 'entry not found'
          @authz.check!(user_id: actor_id, content_type: e.content_type, action: :update)
          ct = @ct_repo.find(e.content_type) or raise AuroraCMS::NotFound, 'content type not found'
          validate!(ct, data)
          e.data = data
          e.updated_by = actor_id
          e.state = :draft if e.state == :published # editing moves back to draft
          @entries.update(e)
          @search.index_entry(e)
          @audit&.record(actor_id: actor_id, action: 'entry.update', target_type: 'entry', target_id: e.id)
          e
        end

        def submit_for_review(entry_id:, actor_id:)
          e = @entries.find(entry_id) or raise AuroraCMS::NotFound, 'entry not found'
          e.state = :in_review
          @entries.update(e)
          @audit&.record(actor_id: actor_id, action: 'entry.submit_review', target_type: 'entry', target_id: e.id)
          e
        end

        def archive(entry_id:, actor_id:)
          e = @entries.find(entry_id) or raise AuroraCMS::NotFound, 'entry not found'
          e.state = :archived
          @entries.update(e)
          @audit&.record(actor_id: actor_id, action: 'entry.archive', target_type: 'entry', target_id: e.id)
          e
        end

        def get_by_slug(content_type:, locale:, slug:)
          @entries.find_by_slug(content_type, locale, slug)
        end

        private
        def validate!(ct, data)
          ct.fields.each do |f|
            v = data[f.name.to_s] || data[f.name.to_sym]
            if f.required && (v.nil? || (v.respond_to?(:empty?) && v.empty?))
              raise AuroraCMS::ValidationError, "#{f.name} is required"
            end
            next if v.nil?
            case f.type
            when :string, :text, :markdown
              if f.validations&.dig(:min) && v.to_s.length < f.validations[:min]
                raise AuroraCMS::ValidationError, "#{f.name} length < min"
              end
              if f.validations&.dig(:max) && v.to_s.length > f.validations[:max]
                raise AuroraCMS::ValidationError, "#{f.name} length > max"
              end
              if f.validations&.dig(:regex) && !(v.to_s =~ Regexp.new(f.validations[:regex]))
                raise AuroraCMS::ValidationError, "#{f.name} does not match pattern"
              end
            when :integer, :float
              num = f.type == :integer ? v.to_i : v.to_f
              if f.validations&.dig(:min) && num < f.validations[:min]
                raise AuroraCMS::ValidationError, "#{f.name} < min"
              end
              if f.validations&.dig(:max) && num > f.validations[:max]
                raise AuroraCMS::ValidationError, "#{f.name} > max"
              end
            when :boolean
              unless v == true || v == false
                raise AuroraCMS::ValidationError, "#{f.name} must be boolean"
              end
            when :date
              begin
                Time.parse(v.to_s)
              rescue
                raise AuroraCMS::ValidationError, "#{f.name} must be date/time"
              end
            when :json
              unless v.is_a?(Hash) || v.is_a?(Array)
                raise AuroraCMS::ValidationError, "#{f.name} must be json object/array"
              end
            when :asset
              # expect asset id string
              raise AuroraCMS::ValidationError, "#{f.name} must be asset id" unless v.to_s.match(/\A[0-9a-f\-]{10,}\z/)
            when :list
              raise AuroraCMS::ValidationError, "#{f.name} must be list" unless v.is_a?(Array)
            end
            if (enum = f.validations&.dig(:enum)) && !enum.include?(v)
              raise AuroraCMS::ValidationError, "#{f.name} must be one of: #{enum.join(', ')}"
            end
          end
          true
        end
      end
    end
  end
end
