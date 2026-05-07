module Api
  class BaseController < ActionController::API
    private

      def render_result(result, serializer:)
        if result.success?
          return head result.status if result.status == :no_content

          render json: serializer.call(result.data), status: result.status
        else
          render json: { errors: result.errors }, status: result.status
        end
      end
  end
end
