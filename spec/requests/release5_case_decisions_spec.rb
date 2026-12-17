# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 5 case-study decision walkthroughs", type: :request do
  {
    "/case-studies/construction-management-platform" => [
      "Which bill can move forward?",
      "$51,600",
      "$2,400",
      "Walk through an invoice check",
      "/solutions/construction#invoice-review"
    ],
    "/case-studies/serva-legal-process-serving" => [
      "Which address reaches dispatch?",
      "Unit B",
      "Review an intake handoff",
      "/solutions/legal#intake-review"
    ],
    "/case-studies/shoreline-waste-logistics" => [
      "Checkout moved to Friday",
      "Review a dispatch change",
      "/solutions/logistics#dispatch-review"
    ],
    "/case-studies/private-clinic-booking-scribe" => [
      "What reaches the chart?",
      "six weeks",
      "Review a clinic workflow",
      "/solutions/private-clinics#clinic-review"
    ]
  }.each do |path, phrases|
    it "renders the flagship decision on #{path}" do
      get path
      expect(response).to have_http_status(:ok)
      phrases.each { |phrase| expect(response.body).to include(phrase) }
      expect(response.body).to include("Discuss a project")
      expect(response.body).to include("Client project")
      expect(response.body).not_to include("Measured time from visit to signature is omitted")
    end
  end

  it "keeps client vs sample filters working on the portfolio" do
    get "/case-studies"
    expect(response).to have_http_status(:ok)
    expect(response.body).to match(/client project|delivered/i)
    expect(response.body).to match(/sample|workflow/i)

    get "/case-studies", params: { type: "client", industry: "construction" }
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("construction-management-platform").or include("Keeping three companies").or include("QuickBooks")
  end

  %w[
    ai-deal-analyzer
    vestra-payments
    zofi-cash-fintech
    golfpay360-tee-time-booking
    red-dragon-hvac
    eventvesta-ai-marketing
    instashowing-real-estate
    word-of-mouth-modernization
    restaurant-resource-rescue
    atp-pilates-platform
  ].each do |slug|
    it "includes a decision walkthrough on /case-studies/#{slug}" do
      get "/case-studies/#{slug}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("decision-walkthrough").or include("Decision:")
    end
  end
end
