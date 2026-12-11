# frozen_string_literal: true

module Schedulin
  module Analytics
    module Types
      class SnapshotsAnalyticsResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Schedulin::Analytics::Types::SnapshotsAnalyticsResponseDataItem] }, optional: false, nullable: false

        field :next_cursor, -> { String }, optional: false, nullable: true, api_name: "nextCursor"

        field :has_more, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasMore"
      end
    end
  end
end
