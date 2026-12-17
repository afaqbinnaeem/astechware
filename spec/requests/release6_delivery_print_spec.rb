# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 6 delivery and procurement", type: :request do
  it "adds an illustrative first milestone on methodology" do
    get "/methodology"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("What would you accept as a working first milestone?")
    expect(response.body).to include("Company mismatch")
    expect(response.body).to include("Nothing posts to Company B")
    expect(response.body).to include("illustrative acceptance test")
    expect(response.body).to include("follow-the-line")
    expect(response.body).to include("After payment, you receive full intellectual property ownership")
    expect(response.body).not_to include("approved by compliance teams")
  end

  it "publishes the buyer checklist and printable overview on derisk" do
    get "/how-we-derisk-projects"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include('id="buyer-checklist"')
    expect(response.body).to include("What to agree before work begins")
    expect(response.body).to include("Who decides what goes live?")
    expect(response.body).to include("Can a different team maintain it later?")
    expect(response.body).to include("Print or save overview")
    expect(response.body).to include("data-print-worksheet")
    expect(response.body).not_to include("Download PDF")
    expect(response.body).not_to include("25,000")
    expect(response.body).not_to include("$25,000")
    expect(response.body).to include("Discuss our project requirements")
    expect(response.body).to include("first-milestone")
    expect(response.body).to include("After payment, you receive full intellectual property ownership")
    expect(response.body).not_to include("Full client ownership from day one")
    expect(response.body).to include(WorkflowOffer::CUSTOMER_PROMISE)
  end

  it "keeps the shared written-assessment confirmation available" do
    expect(WorkflowOffer::CONFIRMATION).to include("short written assessment")
  end
end
