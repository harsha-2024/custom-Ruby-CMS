# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path('../lib', __dir__))
require 'aurora_cms'

# --- Configure ---
AuroraCMS.configure do |c|
  c.renderer        = AuroraCMS::Adapters::Render::ERBRenderer.new
  c.search_adapter  = AuroraCMS::Adapters::Search::TestAdapter.new
  c.storage_adapter = AuroraCMS::Adapters::Storage::LocalAdapter.new(root: './tmp_storage')
  c.webhooks_adapter= AuroraCMS::Adapters::Webhooks::TestAdapter.new

  c.repositories[:content_types] = AuroraCMS::Domain::Repositories::InMemory::ContentTypesRepository.new
  c.repositories[:entries]       = AuroraCMS::Domain::Repositories::InMemory::EntriesRepository.new
  c.repositories[:assets]        = AuroraCMS::Domain::Repositories::InMemory::AssetsRepository.new
  c.repositories[:users]         = AuroraCMS::Domain::Repositories::InMemory::UsersRepository.new
  c.repositories[:webhooks]      = AuroraCMS::Domain::Repositories::InMemory::WebhooksRepository.new
  c.repositories[:audit_logs]    = AuroraCMS::Domain::Repositories::InMemory::AuditLogsRepository.new
end

cfg = AuroraCMS.configuration

ct_repo   = cfg.repositories[:content_types]
entry_repo= cfg.repositories[:entries]
asset_repo= cfg.repositories[:assets]
user_repo = cfg.repositories[:users]
wh_repo   = cfg.repositories[:webhooks]
audit_repo= cfg.repositories[:audit_logs]

# --- Seed roles and users ---
admin_role = AuroraCMS::Domain::Entities::Role.new(id: 'role_admin', name: 'Admin', permissions: Hash.new { |h,k| h[k] = [:create,:update,:publish,:unpublish,:delete] })
editor_role= AuroraCMS::Domain::Entities::Role.new(id: 'role_editor', name: 'Editor', permissions: {})
# Add permissions for specific types dynamically later
user_repo.upsert_role(admin_role)
user_repo.upsert_role(editor_role)

admin  = AuroraCMS::Domain::Entities::User.new(id: 'u_admin', email: 'admin@example.com', name: 'Admin', role_id: 'role_admin')
editor = AuroraCMS::Domain::Entities::User.new(id: 'u_editor', email: 'ed@example.com', name: 'Editor', role_id: 'role_editor')
user_repo.upsert_user(admin)
user_repo.upsert_user(editor)

# --- Define content types ---
cts = AuroraCMS::Domain::Services::ContentTypeService.new(repo: ct_repo)
blog = cts.define_type(name: 'Blog Post', api_name: 'blog_post', fields: [
  { name: :title,    type: :string,  required: true, validations: { min: 3, max: 120 } },
  { name: :slug,     type: :string,  required: true, validations: { regex: '^[a-z0-9\-]+$' } },
  { name: :body,     type: :markdown,required: true, validations: { min: 20 } },
  { name: :tags,     type: :list,    required: false },
  { name: :hero_id,  type: :asset,   required: false },
  { name: :status,   type: :string,  required: true, validations: { enum: ['draft','final'] } }
])

pages = cts.define_type(name: 'Page', api_name: 'page', fields: [
  { name: :title, type: :string, required: true },
  { name: :slug,  type: :string, required: true, validations: { regex: '^[a-z0-9\-]+$' } },
  { name: :blocks,type: :json,   required: true }
])

# grant editor permissions for defined types
editor_role.permissions['blog_post'] = [:create,:update,:publish]
editor_role.permissions['page']      = [:create,:update]
user_repo.upsert_role(editor_role)

# --- Initialize services ---
authz   = AuroraCMS::Domain::Services::AuthZService.new(users_repo: user_repo)
search  = AuroraCMS::Domain::Services::SearchService.new(adapter: cfg.search_adapter)
audit   = AuroraCMS::Domain::Services::AuditService.new(repo: audit_repo)
media   = AuroraCMS::Domain::Services::MediaService.new(repo: asset_repo, storage_adapter: cfg.storage_adapter)
version = AuroraCMS::Domain::Services::VersioningService.new(entries_repo: entry_repo)
publish = AuroraCMS::Domain::Services::PublishingService.new(entries_repo: entry_repo, webhooks_repo: wh_repo, versioning_svc: version, webhooks_adapter: cfg.webhooks_adapter, audit_svc: audit)
entries = AuroraCMS::Domain::Services::EntryService.new(entries_repo: entry_repo, content_types_repo: ct_repo, users_repo: user_repo, authz_svc: authz, search_svc: search, audit_svc: audit)
render  = AuroraCMS::Domain::Services::RenderService.new(renderer: cfg.renderer)
sched   = AuroraCMS::Domain::Services::SchedulingService.new(entries_repo: entry_repo, publishing_svc: publish)

# --- Subscribe a webhook ---
wh = AuroraCMS::Domain::Entities::Webhook.new(id: AuroraCMS::Utils::UUID.v4, event: 'entry.published', target_url: 'https://example.test/webhook')
wh_repo.subscribe(wh)

# --- Upload an asset ---
img_io = StringIO.new('fake-binary-data')
asset = media.upload(io: img_io, filename: 'hero.jpg', content_type: 'image/jpeg', metadata: { alt: 'Hero' })

# --- Create content in EN & FR ---
post_en = entries.create(content_type: 'blog_post', locale: 'en', slug: 'hello-world', data: {
  'title' => 'Hello World', 'slug' => 'hello-world',
  'body' => '## Welcome to our blog
This is the first post. Lots of great content...',
  'tags' => ['intro','news'], 'hero_id' => asset.id, 'status' => 'final'
}, actor_id: 'u_editor')

post_fr = entries.create(content_type: 'blog_post', locale: 'fr', slug: 'bonjour-monde', data: {
  'title' => 'Bonjour Monde', 'slug' => 'bonjour-monde',
  'body' => '## Bienvenue
Ceci est le premier article...',
  'tags' => ['intro'], 'hero_id' => asset.id, 'status' => 'final'
}, actor_id: 'u_editor')

# --- Submit for review & publish EN ---
entries.submit_for_review(entry_id: post_en.id, actor_id: 'u_editor')
publish.publish!(entry: post_en, actor_id: 'u_editor')

# --- Schedule FR publish for 5 seconds later ---
future_time = Time.now + 5
sched.schedule_publish(entry_id: post_fr.id, at: future_time, actor_id: 'u_editor')

# Simulate scheduler tick loop
3.times do
  sched.tick!(now: Time.now)
  sleep 2
end

# --- Render a template ---
template = "<article>
  <h1><%= entry['title'] %></h1>
  <div class='body'><%= entry['body'] %></div>
  <p class='meta'>Slug: <%= meta[:slug] %> | Locale: <%= meta[:locale] %> | Version: <%= meta[:version] %></p>
</article>"
html = render.render(entry: post_en, template: template)
puts html

# --- Search ---
res = search.query(q: 'welcome')
puts "
Search results count: #{res.size}"

# --- Audit log summary ---
puts "
Audit events: #{audit.all.size}"
audit.all.first(5).each { |e| puts "  #{e.created_at} #{e.action} -> #{e.target_type}:#{e.target_id}" }

puts "
Done."
