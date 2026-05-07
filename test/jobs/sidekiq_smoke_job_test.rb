require "test_helper"

class SidekiqSmokeJobTest < ActiveJob::TestCase
  test "runs successfully" do
    assert_equal true, SidekiqSmokeJob.perform_now("test")
  end

  test "enqueues on the default queue" do
    assert_enqueued_with(job: SidekiqSmokeJob, queue: "default") do
      SidekiqSmokeJob.perform_later("test")
    end
  end
end
