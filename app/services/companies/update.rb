module Companies
  class Update < ApplicationService
    def initialize(id:, params:)
      @id = id
      @params = params
    end

    def call
      company = Company.find_by(id: @id)
      return ServiceResult.failure("Company not found", status: :not_found) unless company

      if company.update(AttributesBuilder.new(@params).build)
        DomainEvents::EventBus.instance.publish("company.updated", company_id: company.id)
        ServiceResult.success(company)
      else
        ServiceResult.failure(company.errors.full_messages)
      end
    end
  end
end
