class Company < ApplicationRecord
  has_many :employees, dependent: :destroy

  validates :name, presence: true
  validates :domain, uniqueness: { allow_blank: true, case_sensitive: false }
end
