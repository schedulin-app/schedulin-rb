# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class ListCommentsRequest < Internal::Types::Model
        field :social_account_ids, -> { String }, optional: true, nullable: false, api_name: "socialAccountIds"

        field :platforms, -> { Schedulin::Comments::Types::ListCommentsRequestPlatformsItem }, optional: true, nullable: false

        field :post_id, -> { String }, optional: true, nullable: false, api_name: "postId"

        field :needs_reply, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "needsReply"

        field :unread, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :triage_status, -> { Schedulin::Comments::Types::ListCommentsRequestTriageStatus }, optional: true, nullable: false, api_name: "triageStatus"

        field :since, -> { String }, optional: true, nullable: false

        field :cursor, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
