module Employees
  class Show < ApplicationService
    def initialize(company_id:, id:)
      @company_id = company_id
      @id = id
    end

    def call
      employee = Employee.find_by(company_id: @company_id, id: @id)
      return ServiceResult.failure("Employee not found", status: :not_found) unless employee

      ServiceResult.success(employee)
    end
  end
end
