class ServiceResult
  attr_reader :data, :errors, :status

  def initialize(success:, data: nil, errors: [], status: nil)
    @success = success
    @data = data
    @errors = Array(errors)
    @status = status
  end

  def success?
    @success
  end

  def failure?
    !success?
  end

  def self.success(data = nil, status: :ok)
    new(success: true, data: data, status: status)
  end

  def self.failure(errors, status: :unprocessable_entity)
    new(success: false, errors: errors, status: status)
  end
end
