require "test_helper"

class MissionControl::Jobs::DiscardsControllerTest < ActionDispatch::IntegrationTest
  test "failed jobs render inline discard confirmations" do
    FailingJob.set(queue: "queue_1").perform_later(42)
    perform_enqueued_jobs_async

    get mission_control_jobs.application_jobs_url(@application, :failed, filter: { queue_name: "queue_1" })

    assert_response :ok
    assert_select "details.confirm-action", minimum: 2
    assert_select "details.confirm-action summary", text: "Discard selection", count: 1
    assert_select "details.confirm-action summary", text: "Discard", count: 1
    assert_includes response.body, "filter%5Bqueue_name%5D=queue_1"
    assert_select "script", count: 0
  end

  test "job details render an inline discard confirmation" do
    FailingJob.perform_later(42)
    perform_enqueued_jobs_async

    job = ActiveJob.jobs.failed.first
    get mission_control_jobs.application_job_url(@application, job.job_id)

    assert_response :ok
    assert_select "details.confirm-action summary", text: "Discard", count: 1
    assert_select "details.confirm-action", /Confirm discard/
    assert_select "script", count: 0
  end
end
