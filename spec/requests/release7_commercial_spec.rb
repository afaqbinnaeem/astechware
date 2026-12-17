# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 7 commercial pages and guides", type: :request do
  it "keeps homepage SEO and H1 snapshot intact" do
    get "/"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Software that takes the busywork off")
    expect(response.body).to include("Book a 30-min call")
    expect(response.body).to include("hero-industry-stage")
  end

  {
    "/solutions/construction" => [
      "Custom construction software for general contractors",
      "See the three-company platform",
      "two-paths",
      "invoice-review",
      "subcontractor-invoice-checks",
      "/solutions/construction/subcontractor-invoice-automation"
    ],
    "/solutions/legal" => [
      "Custom software for process serving firms",
      "Follow an instruction through Serva Legal",
      "intake-review",
      "case-study"
    ],
    "/solutions/logistics" => [
      "Route planning software and driver apps for service teams",
      "See Shoreline",
      "can-valet-demo",
      "dispatch-review",
      "/solutions/logistics/can-valet-software",
      "rolloff-container-availability"
    ],
    "/solutions/private-clinics" => [
      "Clinic booking, reminders and provider-reviewed visit notes",
      "See booking and visit notes at a private clinic",
      "appointment-timeline",
      "clinic-review"
    ],
    "/solutions/healthcare" => [
      "Healthcare software and EHR integration",
      "I run a clinic",
      "I need an EHR connection",
      "/solutions/private-clinics",
      "/integrations/fhir-ehr"
    ],
    "/integrations/quickbooks-online" => [
      "QuickBooks Online integration for job costs and approvals",
      "The total can be right while the company is wrong",
      "Check the company before posting"
    ],
    "/integrations/fhir-ehr" => [
      "EHR integration with FHIR and athenahealth",
      "Reading an appointment and writing a signed note",
      "synthetic-views"
    ]
  }.each do |path, phrases|
    it "strengthens #{path}" do
      get path
      expect(response).to have_http_status(:ok)
      phrases.each { |phrase| expect(response.body).to include(phrase) }
      expect(response.body).not_to include("$25,000")
    end
  end

  {
    "construction-estimating-automation" => "follow-the-line",
    "multi-company-construction-software-quickbooks" => "/integrations/quickbooks-online",
    "process-server-software-guide" => "one-instruction",
    "automate-affidavit-of-service" => "intake-review",
    "route-planning-software-service-businesses" => "from-booking",
    "proof-of-service-app-photo-gps" => "from-photo",
    "ai-scribe-for-clinics-soap-notes" => "synthetic-views",
    "google-business-profile-hvac-job-photos" => "red-dragon-hvac",
    "home-service-business-automation" => "/solutions/home-services"
  }.each do |slug, marker|
    it "wires guide #{slug} to proof or action" do
      get "/blogs/#{slug}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(marker)
    end
  end

  it "keeps the four review keys and shared offer" do
    %w[construction legal logistics healthcare].each do |key|
      get "/contact", params: { review: key }
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(WorkflowOffer::CUSTOMER_PROMISE)
    end
  end
end
