# frozen_string_literal: true

module Vatsense
  module Models
    # @see Vatsense::Resources::Confirmations
    class ConfirmationResponse < Vatsense::Internal::Type::BaseModel
      # @!attribute code
      #
      #   @return [Integer]
      required :code, Integer

      # @!attribute data
      #
      #   @return [Vatsense::Models::Confirmation]
      required :data, -> { Vatsense::Models::Confirmation }

      # @!attribute success
      #
      #   @return [Boolean]
      required :success, Vatsense::Internal::Type::Boolean
    end
  end
end
