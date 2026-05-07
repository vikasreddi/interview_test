require "test_helper"

class EmployeeTest < ActiveSupport::TestCase
  test "requires identity fields and company" do
    employee = Employee.new

    assert_not employee.valid?
    assert_includes employee.errors[:company], "must exist"
    assert_includes employee.errors[:first_name], "can't be blank"
    assert_includes employee.errors[:last_name], "can't be blank"
    assert_includes employee.errors[:email], "can't be blank"
  end

  test "requires unique email inside a company" do
    employee = Employee.new(
      company: companies(:acme),
      first_name: "Another",
      last_name: "Person",
      email: employees(:alex).email,
      status: "active"
    )

    assert_not employee.valid?
    assert_includes employee.errors[:email], "has already been taken"
  end

  test "allows same email in different companies" do
    employee = Employee.new(
      company: companies(:globex),
      first_name: "Alex",
      last_name: "Rivera",
      email: employees(:alex).email,
      status: "active"
    )

    assert employee.valid?
  end
end
