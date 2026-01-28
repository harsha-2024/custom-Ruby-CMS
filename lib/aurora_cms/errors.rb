# frozen_string_literal: true

module AuroraCMS
  class Error < StandardError; end
  class NotFound < Error; end
  class ValidationError < Error; end
  class PermissionDenied < Error; end
  class WorkflowError < Error; end
end
