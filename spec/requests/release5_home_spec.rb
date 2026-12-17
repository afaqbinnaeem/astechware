# frozen_string_literal: true

require "rails_helper"
require "nokogiri"

RSpec.describe "Release 5 homepage and shared offer", type: :request do
  HOME_TITLE = "Custom Software & AI Automation for Operations Teams | A'sTechware"
  HOME_DESCRIPTION = "A'sTechware builds custom software and AI for contractors, clinics, process serving firms and route operators. Explore real projects and how they work."
  OFFER = "Bring one task that slows your team down. In a free 30-minute call, we’ll walk through it with you. Afterward, you’ll receive a short written assessment of the problem and one practical change to try."

  it "keeps homepage H1, SEO title and description unchanged" do
    get "/"
    expect(response).to have_http_status(:ok)
    doc = Nokogiri::HTML(response.body)
    h1 = doc.at_css("h1[data-page-h1]").text.gsub(/\s+/, " ").strip
    expect(h1).to include("Software that takes the busywork off")
    expect(h1).to include("legal teams")
    expect(doc.at_css("title").text).to eq(HOME_TITLE)
    expect(doc.at_css('meta[name="description"]')["content"]).to eq(HOME_DESCRIPTION)
  end

  it "orders proof sections before the industry catalogue" do
    get "/"
    body = response.body
    expect(body.index('id="astechware_logos"')).to be < body.index('id="featured-work"')
    expect(body.index('id="featured-work"')).to be < body.index('id="where-work-gets-stuck"')
    expect(body.index('id="where-work-gets-stuck"')).to be < body.index('id="ahmad_clients"')
    expect(body.index('id="ahmad_clients"')).to be < body.index('id="what-we-build"')
    expect(body.index('id="what-we-build"')).to be < body.index('id="industries-we-serve"')
    expect(body.index('id="about_us"')).to be < body.index('id="home-faq"')
    expect(body.index('id="home-faq"')).to be < body.index('id="contact_us"')
  end

  it "keeps the live hero CTAs, industry stage, and featured client cards" do
    get "/"
    doc = Nokogiri::HTML(response.body)
    expect(response.body).to include("Book a 30-min call")
    expect(response.body).to match(/See the work we(&#39;|&apos;|')ve delivered/)
    expect(response.body).to include("See the contractor project")
    expect(response.body).to include("hero-industry-stage")
    expect(response.body).to include("hero-industry-slide")
    expect(response.body).not_to include("Illustrative company labels")
    expect(response.body).not_to include("hero-contractor-example")
    expect(response.body).to include("What we built for clients")
    expect(response.body).to include("Client project · Construction")
    expect(response.body).to include("Keeping three companies")
    primary = doc.css(".hero-cta-row .btn-primary")
    expect(primary.length).to eq(1)
  end

  it "shows the shared written-assessment offer on home and contact review routes" do
    get "/"
    expect(response.body).to include(OFFER)

    %w[construction healthcare logistics legal].each do |key|
      get "/contact", params: { review: key }
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(OFFER)
      expect(response.body).not_to include("No written deliverable")
    end
  end

  it "confirms a review submission with the written-assessment message" do
    expect(WorkflowOffer::CONFIRMATION).to include("short written assessment")
  end
end
