# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class ReplyCommentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :message, -> { String }, optional: false, nullable: false
      end
    end
  end
end
