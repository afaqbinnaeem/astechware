# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 7 nested service pages", type: :request do
  it "serves the subcontractor invoice automation page" do
    get "/solutions/construction/subcontractor-invoice-automation"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Does this subcontractor bill match the work you approved?")
    expect(response.body).to include("$12,000")
    expect(response.body).to include("$2,400")
    expect(response.body).to include("Proposed check")
    expect(response.body).to include("data-print-worksheet")
    expect(response.body).to include("construction-management-platform")
    expect(response.body).to include("invoice-review")
    expect(response.body).to include(WorkflowOffer::CUSTOMER_PROMISE)
    expect(response.body).to include("Discuss a project")
    expect(response.body).not_to include("Download PDF")
    expect(response.body).not_to include("$25,000")
  end

  it "serves the can valet software page" do
    get "/solutions/logistics/can-valet-software"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("When checkout moves, which stops should your driver make?")
    expect(response.body).to include("Try a sample route change")
    expect(response.body).to include("What does the photo prove?")
    expect(response.body).to include("data-print-worksheet")
    expect(response.body).to include("shoreline-waste-logistics")
    expect(response.body).to include("dispatch-review")
    expect(response.body).to include(WorkflowOffer::CUSTOMER_PROMISE)
    expect(response.body).to include("can-to-curb")
  end

  it "lists each new page once in the sitemap" do
    get "/sitemap.xml"
    expect(response).to have_http_status(:ok)
    expect(response.body.scan("solutions/construction/subcontractor-invoice-automation").size).to eq(1)
    expect(response.body.scan("solutions/logistics/can-valet-software").size).to eq(1)
  end

  it "links parents and related proof to the new pages" do
    get "/solutions/construction"
    expect(response.body).to include("/solutions/construction/subcontractor-invoice-automation")

    get "/solutions/logistics"
    expect(response.body).to include("/solutions/logistics/can-valet-software")

    get "/integrations/quickbooks-online"
    expect(response.body).to include("/solutions/construction/subcontractor-invoice-automation")

    get "/case-studies/construction-management-platform"
    expect(response.body).to include("/solutions/construction/subcontractor-invoice-automation")

    get "/case-studies/shoreline-waste-logistics"
    expect(response.body).to include("/solutions/logistics/can-valet-software")
  end

  it "keeps clinic review mapped to healthcare" do
    get "/contact", params: { review: "healthcare" }
    expect(response).to have_http_status(:ok)
    expect(response.body).to include(WorkflowOffer::CUSTOMER_PROMISE)
  end
end
