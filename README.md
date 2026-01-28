# AuroraCMS

A modular, headless‑first Ruby CMS that supports **complex, end‑to‑end content operations**: content models (schemas), validation, rich workflows (draft → review → publish → archive), versioning, localization, media assets, scheduling, search, rendering, caching (simple), permissions, webhooks, and auditing. Ships with in‑memory repositories plus test adapters so you can run it right away.

## Features
- **Content Modeling**: content types with field definitions (string, text/markdown, integer, float, boolean, date, json, asset, list)
- **Validation**: required, min/max length, enum, regex, number ranges
- **Workflow**: draft → in_review → published → archived; submit/approve/publish/unpublish/archive
- **Versioning**: immutable versions captured on every publish
- **Localization**: locales per entry; helpers for fallback
- **Media**: pluggable storage (local adapter included)
- **Search**: pluggable search (in‑memory test adapter included)
- **Rendering**: ERB template adapter (stdlib) to render entries
- **Scheduling**: schedule publish/unpublish at specific timestamps
- **AuthZ**: role‑based permission checks (create/update/publish for content types)
- **Webhooks**: fire events on publish/unpublish
- **Audit Log**: record who did what and when

## Quickstart
```bash
bundle install
bundle exec ruby examples/end_to_end.rb
```

## Use as a Gem
```ruby
# Gemfile
gem 'aurora_cms', path: '/path/to/aurora_cms'
```

## Status
Reference implementation meant to be extended in production: replace in‑memory repos & test adapters with your infrastructure, add persistent storage, background workers, and authentication.
