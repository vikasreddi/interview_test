require "test_helper"

class Api::V1::CompaniesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @company = companies(:acme)
  end

  test "lists companies" do
    get api_v1_companies_url

    assert_response :success
    assert_equal "Acme Inc", response.parsed_body.first["name"]
  end

  test "creates company through service" do
    assert_difference("Company.count") do
      post api_v1_companies_url, params: {
        company: { name: "Initech", legal_name: "Initech LLC", domain: "initech.example" }
      }, as: :json
    end

    assert_response :created
    assert_equal "Initech", response.parsed_body["name"]
  end

  test "returns validation errors" do
    post api_v1_companies_url, params: { company: { domain: "invalid.example" } }, as: :json

    assert_response :unprocessable_entity
    assert_includes response.parsed_body["errors"], "Name can't be blank"
  end

  test "updates company" do
    patch api_v1_company_url(@company), params: { company: { name: "Acme Updated" } }, as: :json

    assert_response :success
    assert_equal "Acme Updated", response.parsed_body["name"]
  end

  test "deletes company" do
    company = Company.create!(name: "Disposable")

    assert_difference("Company.count", -1) do
      delete api_v1_company_url(company), as: :json
    end

    assert_response :no_content
  end
end
