module Employees
  class AttributesBuilder
    PERMITTED_ATTRIBUTES = %w[first_name last_name email title department hired_on status].freeze

    def initialize(params)
      @params = params.to_h.stringify_keys
    end

    def build
      @params.slice(*PERMITTED_ATTRIBUTES)
    end
  end
end
