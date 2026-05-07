class EmployeeSerializer
  def self.call(resource)
    if resource.respond_to?(:map)
      resource.map { |employee| serialize(employee) }
    else
      serialize(resource)
    end
  end

  def self.serialize(employee)
    {
      id: employee.id,
      company_id: employee.company_id,
      first_name: employee.first_name,
      last_name: employee.last_name,
      email: employee.email,
      title: employee.title,
      department: employee.department,
      hired_on: employee.hired_on,
      status: employee.status,
      created_at: employee.created_at,
      updated_at: employee.updated_at
    }
  end
end
