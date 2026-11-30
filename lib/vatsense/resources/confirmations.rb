# frozen_string_literal: true

module Vatsense
  module Resources
    # Confirmation numbers: the signed record behind each answered check
    class Confirmations
      # The full record behind one of your confirmation numbers, with its signature
      # and `intact`, which says whether the record still matches it. A lookup is
      # never counted. A live key finds live records and a test key test ones; any
      # other number is a 404.
      #
      # @overload retrieve(confirmation_number, request_options: {})
      #
      # @param confirmation_number [String]
      # @param request_options [Vatsense::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Vatsense::Models::ConfirmationResponse]
      def retrieve(confirmation_number, params = {})
        if confirmation_number.nil? || confirmation_number.to_s.empty?
          raise ArgumentError, "confirmation_number must not be empty"
        end

        @client.request(
          method: :get,
          path: ["confirmations/%1$s", confirmation_number.to_s],
          model: Vatsense::Models::ConfirmationResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Vatsense::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
