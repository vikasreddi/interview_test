class CompanySerializer
  def self.call(resource)
    if resource.respond_to?(:map)
      resource.map { |company| serialize(company) }
    else
      serialize(resource)
    end
  end

  def self.serialize(company)
    {
      id: company.id,
      name: company.name,
      legal_name: company.legal_name,
      domain: company.domain,
      active: company.active,
      employee_count: company.employees.size,
      created_at: company.created_at,
      updated_at: company.updated_at
    }
  end
end
