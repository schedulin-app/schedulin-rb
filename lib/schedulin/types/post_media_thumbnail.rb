# frozen_string_literal: true

module Schedulin
  module Types
    class PostMediaThumbnail < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false

      field :thumbnail_url, -> { String }, optional: false, nullable: true, api_name: "thumbnailUrl"
    end
  end
end
