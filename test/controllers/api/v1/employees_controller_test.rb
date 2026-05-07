require "test_helper"

class Api::V1::EmployeesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @company = companies(:acme)
    @employee = employees(:alex)
  end

  test "lists employees for a company" do
    get api_v1_company_employees_url(@company)

    assert_response :success
    assert_equal [ @employee.id ], response.parsed_body.map { |employee| employee["id"] }
  end

  test "filters employees by status" do
    get api_v1_company_employees_url(@company), params: { status: "active" }

    assert_response :success
    assert_equal "active", response.parsed_body.first["status"]
  end

  test "creates employee inside company tenant" do
    assert_difference("Employee.count") do
      post api_v1_company_employees_url(@company), params: {
        employee: {
          first_name: "Taylor",
          last_name: "Morgan",
          email: "taylor@acme.example",
          title: "Designer",
          department: "Product",
          status: "active"
        }
      }, as: :json
    end

    assert_response :created
    assert_equal @company.id, response.parsed_body["company_id"]
  end

  test "does not expose employee across company tenant" do
    get api_v1_company_employee_url(@company, employees(:jordan))

    assert_response :not_found
  end

  test "updates employee" do
    patch api_v1_company_employee_url(@company, @employee), params: {
      employee: { status: "inactive" }
    }, as: :json

    assert_response :success
    assert_equal "inactive", response.parsed_body["status"]
  end

  test "deletes employee" do
    assert_difference("Employee.count", -1) do
      delete api_v1_company_employee_url(@company, @employee), as: :json
    end

    assert_response :no_content
  end
end
