module Api
  module V1
    class CompaniesController < Api::BaseController
      def index
        result = ServiceFactory.call(:list_companies)
        render_result(result, serializer: CompanySerializer)
      end

      def show
        result = ServiceFactory.call(:show_company, id: params[:id])
        render_result(result, serializer: CompanySerializer)
      end

      def create
        result = ServiceFactory.call(:create_company, params: company_params)
        render_result(result, serializer: CompanySerializer)
      end

      def update
        result = ServiceFactory.call(:update_company, id: params[:id], params: company_params)
        render_result(result, serializer: CompanySerializer)
      end

      def destroy
        result = ServiceFactory.call(:delete_company, id: params[:id])
        render_result(result, serializer: CompanySerializer)
      end

      private

        def company_params
          params.fetch(:company, ActionController::Parameters.new).permit(:name, :legal_name, :domain, :active).to_h
        end
    end
  end
end
