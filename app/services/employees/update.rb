module Employees
  class Update < ApplicationService
    def initialize(company_id:, id:, params:)
      @company_id = company_id
      @id = id
      @params = params
    end

    def call
      employee = Employee.find_by(company_id: @company_id, id: @id)
      return ServiceResult.failure("Employee not found", status: :not_found) unless employee

      if employee.update(AttributesBuilder.new(@params).build)
        DomainEvents::EventBus.instance.publish("employee.updated", company_id: @company_id, employee_id: employee.id)
        ServiceResult.success(employee)
      else
        ServiceResult.failure(employee.errors.full_messages)
      end
    end
  end
end
