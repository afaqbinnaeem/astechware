# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Case studies", type: :request do
  OLD_SLUGS = {
    "/case-studies/medical-voice-ai" => "/case-studies/private-clinic-booking-scribe",
    "/case-studies/flss-legal-process-serving" => "/case-studies/serva-legal-process-serving",
    "/case-studies/golfpay360-saas" => "/case-studies/golfpay360-tee-time-booking"
  }.freeze

  def visible_text(html)
    document = Nokogiri::HTML(html)
    document.css("script, style").remove
    document.at("body")&.text.to_s
  end

  it "renders every case study page without visible HTML entities" do
    paths = ["/case-studies"] + CaseStudyCatalog.slugs.map { |slug| "/case-studies/#{slug}" }
    paths.each do |path|
      get path
      expect(response).to have_http_status(:ok), path
      expect(visible_text(response.body)).not_to match(/&[A-Za-z]+;/), path
    end
  end

  it "lists five featured cards, fourteen client cards, and thirty-five workflow cards" do
    get "/case-studies"
    document = Nokogiri::HTML(response.body)

    featured = document.css("#featured-client-projects .case-featured-card")
    clients = document.css("#client-projects .case-study-tile")
    workflows = document.css("#workflow-examples .case-study-tile")

    expect(featured.length).to eq(5)
    expect(clients.length).to eq(14)
    expect(workflows.length).to eq(35)
    expect(featured.css(".case-kind-client").length).to eq(5)
    expect(clients.css(".case-kind-client").length).to eq(14)
    expect(workflows.css(".case-kind-example").length).to eq(35)
    expect(document.css("#client-projects .case-study-tile[data-industry='legal']").length).to eq(1)
    expect(document.css("#workflow-examples .case-study-tile[data-industry='legal']").length).to eq(6)
    expect(document.css("button[data-industry='distribution']").map { |button| button.text.strip }).to eq(["Distribution"])
    expect(document.css("#client-projects .case-study-tile[data-industry='distribution']").length).to eq(1)
    expect(document.css("#workflow-examples .case-study-tile[data-industry='distribution']").length).to eq(1)
  end

  it "redirects the three old addresses and serves the new ones" do
    OLD_SLUGS.each do |old_path, new_path|
      get old_path
      expect(response).to have_http_status(301), old_path
      expect(response.headers["Location"]).to end_with(new_path)

      get new_path
      expect(response).to have_http_status(:ok), new_path
    end
  end

  it "lists other work in the same industry on a case study and a workflow example" do
    get "/case-studies/construction-management-platform"
    document = Nokogiri::HTML(response.body)
    peers = document.at_css("#more-in-industry")
    hrefs = peers.css("a").map { |link| link["href"] }

    expect(peers.at_css("h2").text).to eq("More in Construction")
    expect(hrefs).to include("/case-studies/subcontractor-bid-leveling")
    expect(hrefs).to include("/case-studies/drawing-revision-estimate-impact")
    expect(hrefs).to include("/case-studies/jobsite-drawing-revision-check")
    expect(hrefs).to include("/case-studies/construction-estimate-follow-up")
    expect(hrefs).to include("/case-studies/option-change-after-orders")
    expect(hrefs).not_to include("/case-studies/construction-management-platform")
    expect(hrefs).to include("/case-studies?industry=construction")

    get "/case-studies/subcontractor-bid-leveling"
    workflow = Nokogiri::HTML(response.body).at_css("#more-in-industry")
    workflow_hrefs = workflow.css("a").map { |link| link["href"] }

    expect(workflow_hrefs).to include("/case-studies/construction-management-platform")
    expect(workflow_hrefs).to include("/case-studies/drawing-revision-estimate-impact")
    expect(workflow_hrefs).not_to include("/case-studies/subcontractor-bid-leveling")

    get "/case-studies/shoreline-waste-logistics"
    expect(response.body).to include("/case-studies/warehouse-unbilled-services")

    get "/case-studies/private-clinic-booking-scribe"
    expect(response.body).to include("/case-studies/orthopedic-referral-to-booking")

    get "/case-studies/serva-legal-process-serving"
    expect(response.body).to include("/case-studies/law-firm-inquiry-callbacks")

    get "/case-studies/instashowing-real-estate"
    expect(response.body).to include("/case-studies/brokerage-inquiry-matching")
  end

  it "links the index only to the new paths" do
    get "/case-studies"
    OLD_SLUGS.each_key do |old_path|
      expect(response.body).not_to include(old_path)
    end
  end
end
