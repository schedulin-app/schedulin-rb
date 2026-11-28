# frozen_string_literal: true

module Schedulin
  module Types
    class PostWithRelations < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: false, nullable: true, api_name: "externalId"

      field :caption, -> { String }, optional: false, nullable: false

      field :status, -> { Schedulin::Types::PostStatus }, optional: false, nullable: false

      field :approval_status, -> { Schedulin::Types::PostApprovalStatus }, optional: false, nullable: false, api_name: "approvalStatus"

      field :approval_requested_at, -> { String }, optional: false, nullable: true, api_name: "approvalRequestedAt"

      field :approval_requested_by, -> { String }, optional: false, nullable: true, api_name: "approvalRequestedBy"

      field :approved_at, -> { String }, optional: false, nullable: true, api_name: "approvedAt"

      field :approved_by, -> { String }, optional: false, nullable: true, api_name: "approvedBy"

      field :rejection_reason, -> { String }, optional: false, nullable: true, api_name: "rejectionReason"

      field :scheduled_at, -> { String }, optional: false, nullable: true, api_name: "scheduledAt"

      field :platform_configuration, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true, api_name: "platformConfiguration"

      field :social_account_id, -> { String }, optional: false, nullable: false, api_name: "socialAccountId"

      field :url, -> { String }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: true

      field :posted_at, -> { String }, optional: false, nullable: true, api_name: "postedAt"

      field :error_message, -> { String }, optional: false, nullable: true, api_name: "errorMessage"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"

      field :social_account, -> { Schedulin::Types::SocialAccount }, optional: false, nullable: false, api_name: "socialAccount"

      field :media, -> { Internal::Types::Array[Schedulin::Types::PostMedia] }, optional: false, nullable: false

      field :thumbnail, -> { Schedulin::Types::PostMedia }, optional: false, nullable: true

      field :tags, -> { Internal::Types::Array[Schedulin::Types::Tag] }, optional: false, nullable: false

      field :parts, -> { Internal::Types::Array[Schedulin::Types::PostThreadPart] }, optional: false, nullable: false

      field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
