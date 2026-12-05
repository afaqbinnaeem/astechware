# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Sitemap", type: :request do
  it "returns application/xml with healthcare solution URL" do
    get "/sitemap.xml"
    expect(response).to have_http_status(:ok)
    expect(response.content_type).to include("application/xml")
    expect(response.body).to include("https://astechware.com/solutions/healthcare").or include("/solutions/healthcare")
    expect(response.body).to include("/case-studies/private-clinic-booking-scribe")
    expect(response.body).to include("/privacy-policy")
    expect(response.body).to include("/terms-of-service")
    expect(response.body).to include("<lastmod>")
    expect(response.body).not_to include("/case-studies/medical-voice-ai")
    expect(response.body).not_to include("/case-studies/flss-legal-process-serving")
    expect(response.body).not_to include("/case-studies/golfpay360-saas")
    expect(response.body).not_to include("<priority>")
    expect(response.body).not_to include("<changefreq>")
  end
end
