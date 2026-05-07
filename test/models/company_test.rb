require "test_helper"

class CompanyTest < ActiveSupport::TestCase
  test "requires a name" do
    company = Company.new(domain: "missing-name.example")

    assert_not company.valid?
    assert_includes company.errors[:name], "can't be blank"
  end

  test "requires unique domain when present" do
    company = Company.new(name: "Duplicate", domain: companies(:acme).domain)

    assert_not company.valid?
    assert_includes company.errors[:domain], "has already been taken"
  end
end
