module Employees
  class StatusQueryStrategy
    def initialize(status)
      @status = status
    end

    def apply(scope)
      scope.where(status: @status)
    end
  end
end
