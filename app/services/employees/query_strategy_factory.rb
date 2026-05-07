module Employees
  class QueryStrategyFactory
    def self.build(filters)
      filters = filters.to_h.stringify_keys

      return StatusQueryStrategy.new(filters["status"]) if filters["status"].present?
      return DepartmentQueryStrategy.new(filters["department"]) if filters["department"].present?

      AllQueryStrategy.new
    end
  end
end
