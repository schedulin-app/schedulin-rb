# frozen_string_literal: true

module Schedulin
  module Comments
    module Types
      module ReplyCommentsResponseTriageStatus
        extend Schedulin::Internal::Types::Enum

        OPEN = "OPEN"
        DONE = "DONE"
        ARCHIVED = "ARCHIVED"
      end
    end
  end
end
