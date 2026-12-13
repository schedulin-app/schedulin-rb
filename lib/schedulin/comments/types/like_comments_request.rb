# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class LikeCommentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :liked, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
