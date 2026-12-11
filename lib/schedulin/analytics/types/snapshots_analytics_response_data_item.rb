# frozen_string_literal: true

module Schedulin
  module Analytics
    module Types
      class SnapshotsAnalyticsResponseDataItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :post_id, -> { String }, optional: false, nullable: false, api_name: "postId"

        field :social_account_id, -> { String }, optional: false, nullable: false, api_name: "socialAccountId"

        field :platform, -> { String }, optional: false, nullable: false

        field :collected_at, -> { String }, optional: false, nullable: false, api_name: "collectedAt"

        field :metrics, -> { Object }, optional: true, nullable: false
      end
    end
  end
end
