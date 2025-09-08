require "bundler/setup"
Bundler.require(:default, ENV.fetch("RACK_ENV", "development").to_sym)

set :database_file, File.expand_path("database.yml", __dir__)

enable :sessions
set :session_secret, ENV.fetch("SESSION_SECRET") { "super_secret_key" }

Dir[File.expand_path("../models/*.rb", __dir__)].sort.each  { |f| require f }
Dir[File.expand_path("../helpers/*.rb", __dir__)].sort.each { |f| require f }
Dir[File.expand_path("../routes/*.rb", __dir__)].sort.each  { |f| require f }
