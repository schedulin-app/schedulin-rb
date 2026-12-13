# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      module HideCommentsResponseStatus
        extend Schedulin::Internal::Types::Enum

        ACTIVE = "ACTIVE"
        EDITED = "EDITED"
        REMOVED = "REMOVED"
      end
    end
  end
end
