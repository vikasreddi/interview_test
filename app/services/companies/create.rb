module Companies
  class Create < ApplicationService
    def initialize(params:)
      @params = params
    end

    def call
      company = Company.new(AttributesBuilder.new(@params).build)

      if company.save
        DomainEvents::EventBus.instance.publish("company.created", company_id: company.id)
        ServiceResult.success(company, status: :created)
      else
        ServiceResult.failure(company.errors.full_messages)
      end
    end
  end
end
