require_relative "user_type"

module Types
  class QueryType < GraphQL::Schema::Object
    field :current_user, Types::UserType, null: true

    def current_user
      context[:current_user]
    end
  end
end
