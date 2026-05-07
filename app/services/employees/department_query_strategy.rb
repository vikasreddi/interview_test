module Employees
  class DepartmentQueryStrategy
    def initialize(department)
      @department = department
    end

    def apply(scope)
      scope.where(department: @department)
    end
  end
end
