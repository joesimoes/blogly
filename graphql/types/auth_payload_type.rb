module Types
  class AuthPayloadType < GraphQL::Schema::Object
    field :user, Types::UserType, null: false
    field :token, String, null: false
  end
end
