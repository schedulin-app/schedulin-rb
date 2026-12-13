# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class HideCommentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :hidden, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
