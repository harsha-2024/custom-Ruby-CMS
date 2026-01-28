# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = 'aurora_cms'
  spec.version       = File.read(File.expand_path('lib/aurora_cms/version.rb', __dir__)).match(/VERSION\s*=\s*'([^']+)'/)[1]
  spec.authors       = ['Your Name']
  spec.email         = ['you@example.com']

  spec.summary       = 'Custom CMS with complex end-to-end content operations.'
  spec.description   = 'Content modeling, validation, workflows, versioning, localization, media, search, rendering, scheduling, permissions, webhooks, and auditing.'
  spec.license       = 'MIT'

  spec.files = Dir['lib/**/*', 'README.md', 'LICENSE']
  spec.require_paths = ['lib']
  spec.required_ruby_version = '>= 3.0'
  spec.add_development_dependency 'bundler', '>= 2.3'
end
