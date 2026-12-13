# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      # Which actions this comment's platform supports
      class ListCommentsResponseDataItemActions < Internal::Types::Model
        field :reply, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :like, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :hide, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :delete, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end
