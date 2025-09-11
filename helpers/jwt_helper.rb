require "jwt"

module JwtHelper
  SECRET = ENV.fetch("JWT_SECRET") { "super_secret_key" }

  def self.encode_token(payload)
    JWT.encode(payload, SECRET, "HS256")
  end

  def self.decode_token(token)
    JWT.decode(token, SECRET, true, { algorithm: "HS256" }).first
  rescue
    nil
  end

  def current_user
    auth_header = request.env["HTTP_AUTHORIZATION"]
    token = auth_header.split(" ").last if auth_header
    decoded = JwtHelper.decode_token(token)
    User.find_by(id: decoded["user_id"]) if decoded
  end

  def authenticate!
    halt 401, { error: "Unauthorized" }.to_json unless current_user
  end
end
