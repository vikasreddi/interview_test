module Companies
  class Delete < ApplicationService
    def initialize(id:)
      @id = id
    end

    def call
      company = Company.find_by(id: @id)
      return ServiceResult.failure("Company not found", status: :not_found) unless company

      company.destroy
      DomainEvents::EventBus.instance.publish("company.deleted", company_id: @id)
      ServiceResult.success(nil, status: :no_content)
    end
  end
end
