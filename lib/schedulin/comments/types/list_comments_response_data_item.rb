# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      class ListCommentsResponseDataItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :platform, -> { String }, optional: false, nullable: false

        field :social_account_id, -> { String }, optional: false, nullable: false, api_name: "socialAccountId"

        field :post_id, -> { String }, optional: false, nullable: true, api_name: "postId"

        field :external_post_id, -> { String }, optional: false, nullable: false, api_name: "externalPostId"

        field :external_comment_id, -> { String }, optional: false, nullable: true, api_name: "externalCommentId"

        field :parent_external_comment_id, -> { String }, optional: false, nullable: true, api_name: "parentExternalCommentId"

        field :message, -> { String }, optional: false, nullable: true

        field :author_name, -> { String }, optional: false, nullable: true, api_name: "authorName"

        field :author_external_user_id, -> { String }, optional: false, nullable: true, api_name: "authorExternalUserId"

        field :is_from_account, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isFromAccount"

        field :needs_reply, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "needsReply"

        field :is_hidden, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isHidden"

        field :is_liked, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isLiked"

        field :is_read, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isRead"

        field :status, -> { Schedulin::Comments::Types::ListCommentsResponseDataItemStatus }, optional: false, nullable: false

        field :triage_status, -> { Schedulin::Comments::Types::ListCommentsResponseDataItemTriageStatus }, optional: false, nullable: false, api_name: "triageStatus"

        field :posted_at, -> { String }, optional: false, nullable: true, api_name: "postedAt"

        field :received_at, -> { String }, optional: false, nullable: false, api_name: "receivedAt"

        field :actions, -> { Schedulin::Comments::Types::ListCommentsResponseDataItemActions }, optional: false, nullable: false
      end
    end
  end
end
