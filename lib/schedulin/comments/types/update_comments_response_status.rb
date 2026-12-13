# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      module UpdateCommentsResponseStatus
        extend Schedulin::Internal::Types::Enum

        ACTIVE = "ACTIVE"
        EDITED = "EDITED"
        REMOVED = "REMOVED"
      end
    end
  end
end
