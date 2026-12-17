require "rails_helper"

RSpec.describe "Errors", type: :request do
  around do |example|
    show = Rails.application.env_config["action_dispatch.show_exceptions"]
    detailed = Rails.application.env_config["action_dispatch.show_detailed_exceptions"]
    Rails.application.env_config["action_dispatch.show_exceptions"] = true
    Rails.application.env_config["action_dispatch.show_detailed_exceptions"] = false
    example.run
  ensure
    Rails.application.env_config["action_dispatch.show_exceptions"] = show
    Rails.application.env_config["action_dispatch.show_detailed_exceptions"] = detailed
  end

  it "returns the public not-found page for a missing address" do
    get "/this-page-is-not-on-the-site"
    expect(response).to have_http_status(:not_found)
    expect(response.body).to include("Page not found")
  end

  it "returns the server-error page when a request fails" do
    allow_any_instance_of(HomeController).to receive(:index).and_raise(StandardError, "simulated failure")
    get "/"
    expect(response).to have_http_status(:internal_server_error)
    expect(response.body).to include("500")
  end
end
