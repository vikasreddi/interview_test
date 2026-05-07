class Employee < ApplicationRecord
  STATUSES = %w[active inactive terminated].freeze

  belongs_to :company

  validates :first_name, :last_name, :email, :status, presence: true
  validates :email, uniqueness: { scope: :company_id, case_sensitive: false }
  validates :status, inclusion: { in: STATUSES }
end
