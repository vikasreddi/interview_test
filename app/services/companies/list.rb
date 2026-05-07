module Companies
  class List < ApplicationService
    def call
      ServiceResult.success(Company.order(:name))
    end
  end
end
