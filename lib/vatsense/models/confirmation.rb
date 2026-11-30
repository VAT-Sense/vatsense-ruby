# frozen_string_literal: true

module Vatsense
  module Models
    # The signed record behind a confirmation number.
    #
    # @see Vatsense::Resources::Confirmations
    class Confirmation < Vatsense::Internal::Type::BaseModel
      # @!attribute confirmation_number
      #   The confirmation number, `VS-` (or `VS-TEST-` for a test key) and three groups of four.
      #
      #   @return [String]
      required :confirmation_number, String

      # @!attribute issued_at
      #   When the number was issued (UTC, ISO 8601 with microseconds).
      #
      #   @return [String, nil]
      optional :issued_at, String, nil?: true

      # @!attribute account_id
      #   Your account's id.
      #
      #   @return [Integer, nil]
      optional :account_id, Integer, nil?: true

      # @!attribute request_id
      #   The checking request's id, as its `X-Request-Id` header gave it.
      #
      #   @return [String, nil]
      optional :request_id, String, nil?: true

      # @!attribute test
      #   Whether a test key made the check.
      #
      #   @return [Boolean, nil]
      optional :test, Vatsense::Internal::Type::Boolean, nil?: true

      # @!attribute kind
      #   `vat` or `eori`.
      #
      #   @return [String, nil]
      optional :kind, String, nil?: true

      # @!attribute number
      #   The number checked, with its country code.
      #
      #   @return [String, nil]
      optional :number, String, nil?: true

      # @!attribute requester_number
      #   The requester VAT number sent with the check, if any.
      #
      #   @return [String, nil]
      optional :requester_number, String, nil?: true

      # @!attribute valid
      #   The answer: whether the number was valid.
      #
      #   @return [Boolean, nil]
      optional :valid, Vatsense::Internal::Type::Boolean, nil?: true

      # @!attribute company_name
      #   The company name as the answer gave it.
      #
      #   @return [String, nil]
      optional :company_name, String, nil?: true

      # @!attribute company_address
      #   The company address as the answer gave it.
      #
      #   @return [String, nil]
      optional :company_address, String, nil?: true

      # @!attribute consultation_number
      #   The official consultation number, when the check had one.
      #
      #   @return [String, nil]
      optional :consultation_number, String, nil?: true

      # @!attribute source
      #   Which official service answered, such as `vies` or `gb`.
      #
      #   @return [String, nil]
      optional :source, String, nil?: true

      # @!attribute method
      #   How the source was reached, where recorded.
      #
      #   @return [String, nil]
      optional :method, String, nil?: true

      # @!attribute register
      #   The national register that answered, where one did.
      #
      #   @return [String, nil]
      optional :register, String, nil?: true

      # @!attribute register_version
      #   The date of the register's copy that answered, where one did.
      #
      #   @return [String, nil]
      optional :register_version, String, nil?: true

      # @!attribute source_answered_at
      #   When the source gave the answer (UTC, ISO 8601 with microseconds).
      #
      #   @return [String, nil]
      optional :source_answered_at, String, nil?: true

      # @!attribute served_from_cache
      #   Whether the answer was served from a recent answer instead of a fresh call.
      #
      #   @return [Boolean, nil]
      optional :served_from_cache, Vatsense::Internal::Type::Boolean, nil?: true

      # @!attribute match_result
      #   The overall company details match result, when the check sent `match_` details.
      #
      #   @return [String, nil]
      optional :match_result, String, nil?: true

      # @!attribute key_version
      #   The version of the signing key.
      #
      #   @return [Integer, nil]
      optional :key_version, Integer, nil?: true

      # @!attribute format
      #   The record's format version.
      #
      #   @return [Integer, nil]
      optional :format, Integer, nil?: true

      # @!attribute account_commitment
      #   Format 2: the salted digest of the account link.
      #
      #   @return [String, nil]
      optional :account_commitment, String, nil?: true

      # @!attribute account_salt
      #   Format 2: the salt of the account link (base64).
      #
      #   @return [String, nil]
      optional :account_salt, String, nil?: true

      # @!attribute company_digest
      #   Format 2: the salted digest of the company name and address.
      #
      #   @return [String, nil]
      optional :company_digest, String, nil?: true

      # @!attribute company_salt
      #   Format 2: the salt of the company details (base64); null once they were removed.
      #
      #   @return [String, nil]
      optional :company_salt, String, nil?: true

      # @!attribute digest
      #   The SHA-256 of the signed record (hex).
      #
      #   @return [String, nil]
      optional :digest, String, nil?: true

      # @!attribute signature
      #   The Ed25519 signature of the digest (base64).
      #
      #   @return [String, nil]
      optional :signature, String, nil?: true

      # @!attribute intact
      #   Whether the stored record still matches its signature.
      #
      #   @return [Boolean, nil]
      optional :intact, Vatsense::Internal::Type::Boolean, nil?: true
    end
  end
end
