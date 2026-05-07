module Employees
  class Create < ApplicationService
    def initialize(company_id:, params:)
      @company_id = company_id
      @params = params
    end

    def call
      company = Company.find_by(id: @company_id)
      return ServiceResult.failure("Company not found", status: :not_found) unless company

      employee = company.employees.build(AttributesBuilder.new(@params).build)

      if employee.save
        DomainEvents::EventBus.instance.publish("employee.created", company_id: company.id, employee_id: employee.id)
        ServiceResult.success(employee, status: :created)
      else
        ServiceResult.failure(employee.errors.full_messages)
      end
    end
  end
end
