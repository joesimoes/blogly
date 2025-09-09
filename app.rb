require "sinatra"
require "sinatra/activerecord"
require "./models/user"
require "./config/routes"

set :database_file, "database.yml"
enable :sessions
set :session_secret, "super_secret_key"

class Blogly < Sinatra::Base
  use Routes
  helpers JwtHelper

  post "/graphql" do
    request_payload = JSON.parse(request.body.read)

    result = BloglySchema.execute(
      request_payload["query"],
      variables: request_payload["variables"],
      context: {
        current_user: current_user,
        encode_token: method(:encode_token)
      }
    )

    content_type :json
    result.to_json
  end
end

