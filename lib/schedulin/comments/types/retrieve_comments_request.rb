# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class RetrieveCommentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
