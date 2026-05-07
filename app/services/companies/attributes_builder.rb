module Companies
  class AttributesBuilder
    PERMITTED_ATTRIBUTES = %w[name legal_name domain active].freeze

    def initialize(params)
      @params = params.to_h.stringify_keys
    end

    def build
      @params.slice(*PERMITTED_ATTRIBUTES)
    end
  end
end
