module Employees
  class Delete < ApplicationService
    def initialize(company_id:, id:)
      @company_id = company_id
      @id = id
    end

    def call
      employee = Employee.find_by(company_id: @company_id, id: @id)
      return ServiceResult.failure("Employee not found", status: :not_found) unless employee

      employee.destroy
      DomainEvents::EventBus.instance.publish("employee.deleted", company_id: @company_id, employee_id: @id)
      ServiceResult.success(nil, status: :no_content)
    end
  end
end
