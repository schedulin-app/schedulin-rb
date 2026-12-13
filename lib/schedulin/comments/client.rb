# frozen_string_literal: true

module Schedulin
  module Comments
    class Client
      # @param client [Schedulin::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Comments on the workspace's Facebook, Instagram, Threads and YouTube accounts, the same ones the Community inbox
      # shows. Newest first (by when Schedulin received them); page with `nextCursor` while `hasMore`. Use
      # `needsReply=true` for comments still waiting on a reply, and `since` to fetch only what arrived after your last
      # check. Deleted comments are left out. Each comment's `actions` says what its platform supports.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :social_account_ids
      # @option params [Schedulin::Comments::Types::ListCommentsRequestPlatformsItem, nil] :platforms
      # @option params [String, nil] :post_id
      # @option params [Boolean, nil] :needs_reply
      # @option params [Boolean, nil] :unread
      # @option params [Schedulin::Comments::Types::ListCommentsRequestTriageStatus, nil] :triage_status
      # @option params [String, nil] :since
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.comments.list
      #
      # @return [Schedulin::Comments::Types::ListCommentsResponse]
      def list(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["socialAccountIds"] = params[:social_account_ids] if params.key?(:social_account_ids)
        query_params["platforms"] = params[:platforms] if params.key?(:platforms)
        query_params["postId"] = params[:post_id] if params.key?(:post_id)
        query_params["needsReply"] = params[:needs_reply] if params.key?(:needs_reply)
        query_params["unread"] = params[:unread] if params.key?(:unread)
        query_params["triageStatus"] = params[:triage_status] if params.key?(:triage_status)
        query_params["since"] = params[:since] if params.key?(:since)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v0/comments",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::ListCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.retrieve(id: "id")
      #
      # @return [Schedulin::Comments::Types::RetrieveCommentsResponse]
      def retrieve(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::RetrieveCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes the comment on the platform. Supported on Facebook and Instagram; on Threads, hide it instead. Returns
      # the comment with `status: REMOVED`.
      #
      # @param request_options [Hash]
      # @param params [Schedulin::Comments::Types::DeleteCommentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.delete(id: "id")
      #
      # @return [Schedulin::Comments::Types::DeleteCommentsResponse]
      def delete(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request_data = Schedulin::Comments::Types::DeleteCommentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::DeleteCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates the comment in Schedulin's inbox only; nothing changes on the platform. Set `triageStatus: DONE` once a
      # comment is handled so it drops out of your team's open queue.
      #
      # @param request_options [Hash]
      # @param params [Schedulin::Comments::Types::UpdateCommentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.update(id: "id")
      #
      # @return [Schedulin::Comments::Types::UpdateCommentsResponse]
      def update(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request_data = Schedulin::Comments::Types::UpdateCommentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::UpdateCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Posts a public reply from the connected account and returns it. Supported on Facebook, Instagram, Threads and
      # YouTube. On YouTube a reply to a reply goes to the top-level comment's thread.
      #
      # @param request_options [Hash]
      # @param params [Schedulin::Comments::Types::ReplyCommentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.reply(
      #     id: "id",
      #     message: "message"
      #   )
      #
      # @return [Schedulin::Comments::Types::ReplyCommentsResponse]
      def reply(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request_data = Schedulin::Comments::Types::ReplyCommentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}/replies",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::ReplyCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Likes the comment as the connected account, or removes the like with `liked: false`. Facebook only: Instagram,
      # Threads and YouTube don't let apps like comments.
      #
      # @param request_options [Hash]
      # @param params [Schedulin::Comments::Types::LikeCommentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.like(id: "id")
      #
      # @return [Schedulin::Comments::Types::LikeCommentsResponse]
      def like(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request_data = Schedulin::Comments::Types::LikeCommentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}/like",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::LikeCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Hides the comment from everyone except its author, or unhides it with `hidden: false`. Supported on Facebook,
      # Instagram and Threads.
      #
      # @param request_options [Hash]
      # @param params [Schedulin::Comments::Types::HideCommentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.comments.hide(id: "id")
      #
      # @return [Schedulin::Comments::Types::HideCommentsResponse]
      def hide(request_options: {}, **params)
        params = Schedulin::Internal::Types::Utils.normalize_keys(params)
        request_data = Schedulin::Comments::Types::HideCommentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Schedulin::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v0/comments/#{URI.encode_uri_component(params[:id].to_s)}/hide",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Schedulin::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Schedulin::Comments::Types::HideCommentsResponse.load(response.body))
        else
          error_class = Schedulin::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
