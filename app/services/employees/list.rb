module Employees
  class List < ApplicationService
    def initialize(company_id:, filters: {})
      @company_id = company_id
      @filters = filters
    end

    def call
      company = Company.find_by(id: @company_id)
      return ServiceResult.failure("Company not found", status: :not_found) unless company

      scope = company.employees.order(:last_name, :first_name)
      employees = QueryStrategyFactory.build(@filters).apply(scope)

      ServiceResult.success(employees)
    end
  end
end
