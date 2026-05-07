class ServiceFactory
  SERVICES = {
    list_companies: Companies::List,
    show_company: Companies::Show,
    create_company: Companies::Create,
    update_company: Companies::Update,
    delete_company: Companies::Delete,
    list_employees: Employees::List,
    show_employee: Employees::Show,
    create_employee: Employees::Create,
    update_employee: Employees::Update,
    delete_employee: Employees::Delete
  }.freeze

  def self.call(service_name, **)
    SERVICES.fetch(service_name).call(**)
  end
end
