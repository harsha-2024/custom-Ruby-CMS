# frozen_string_literal: true

module AuroraCMS
  module Domain
    module Services
      class AuthZService
        def initialize(users_repo:)
          @users = users_repo
        end
        def check!(user_id:, content_type:, action:)
          user = @users.find_user(user_id)
          raise AuroraCMS::PermissionDenied, 'user not found' unless user
          role = @users.find_role(user.role_id)
          perms = (role&.permissions || {})[content_type] || []
          raise AuroraCMS::PermissionDenied, "missing permission: #{action} for #{content_type}" unless perms.include?(action)
          true
        end
      end
    end
  end
end
