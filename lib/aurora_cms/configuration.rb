# frozen_string_literal: true

module AuroraCMS
  class Configuration
    attr_accessor :logger, :default_locale, :search_adapter, :storage_adapter, :webhooks_adapter, :renderer
    attr_reader :repositories

    def initialize
      @logger = TaggedLogger.new($stdout)
      @default_locale = 'en'
      @search_adapter = AuroraCMS::Adapters::Search::TestAdapter.new
      @storage_adapter = AuroraCMS::Adapters::Storage::LocalAdapter.new(root: './storage')
      @webhooks_adapter = AuroraCMS::Adapters::Webhooks::TestAdapter.new
      @renderer = AuroraCMS::Adapters::Render::ERBRenderer.new

      @repositories = {
        content_types: nil,
        entries: nil,
        assets: nil,
        users: nil,
        webhooks: nil,
        audit_logs: nil
      }
    end
  end
end
