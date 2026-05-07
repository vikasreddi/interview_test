class SidekiqSmokeJob < ApplicationJob
  queue_as :default

  def perform(message = "sidekiq smoke test")
    Rails.logger.info("[SidekiqSmokeJob] #{message}")
    true
  end
end
