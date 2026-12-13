# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class UpdateCommentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :read, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :triage_status, -> { Schedulin::Comments::Types::UpdateCommentsRequestTriageStatus }, optional: true, nullable: false, api_name: "triageStatus"
      end
    end
  end
end
