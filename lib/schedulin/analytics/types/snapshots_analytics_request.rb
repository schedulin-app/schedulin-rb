# frozen_string_literal: true

module Schedulin
  module Analytics
    module Types
      class SnapshotsAnalyticsRequest < Internal::Types::Model
        field :collected_after, -> { String }, optional: true, nullable: false, api_name: "collectedAfter"

        field :cursor, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :platforms, -> { Schedulin::Analytics::Types::SnapshotsAnalyticsRequestPlatformsItem }, optional: true, nullable: false

        field :social_account_ids, -> { String }, optional: true, nullable: false, api_name: "socialAccountIds"
      end
    end
  end
end
