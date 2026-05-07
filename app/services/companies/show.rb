module Companies
  class Show < ApplicationService
    def initialize(id:)
      @id = id
    end

    def call
      company = Company.find_by(id: @id)
      return ServiceResult.failure("Company not found", status: :not_found) unless company

      ServiceResult.success(company)
    end
  end
end
