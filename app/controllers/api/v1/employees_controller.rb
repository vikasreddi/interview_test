module Api
  module V1
    class EmployeesController < Api::BaseController
      def index
        result = ServiceFactory.call(:list_employees, company_id: params[:company_id], filters: employee_filters)
        render_result(result, serializer: EmployeeSerializer)
      end

      def show
        result = ServiceFactory.call(:show_employee, company_id: params[:company_id], id: params[:id])
        render_result(result, serializer: EmployeeSerializer)
      end

      def create
        result = ServiceFactory.call(:create_employee, company_id: params[:company_id], params: employee_params)
        render_result(result, serializer: EmployeeSerializer)
      end

      def update
        result = ServiceFactory.call(:update_employee, company_id: params[:company_id], id: params[:id], params: employee_params)
        render_result(result, serializer: EmployeeSerializer)
      end

      def destroy
        result = ServiceFactory.call(:delete_employee, company_id: params[:company_id], id: params[:id])
        render_result(result, serializer: EmployeeSerializer)
      end

      private

        def employee_params
          params.fetch(:employee, ActionController::Parameters.new).permit(:first_name, :last_name, :email, :title, :department, :hired_on, :status).to_h
        end

        def employee_filters
          params.permit(:status, :department).to_h
        end
    end
  end
end
