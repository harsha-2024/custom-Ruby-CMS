# frozen_string_literal: true

module AuroraCMS
  module Adapters
    module Render
      class ERBRenderer
        def render(template_str:, assigns: {})
          ERB.new(template_str).result_with_hash(assigns)
        end
      end
    end
  end
end
