require "sinatra"
require "sinatra/activerecord"
require "./models/user"
require "./config/routes"

set :database_file, "database.yml"
enable :sessions
set :session_secret, "super_secret_key"

class Blogly < Sinatra::Base
  use Routes
end

