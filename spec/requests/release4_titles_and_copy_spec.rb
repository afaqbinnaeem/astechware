# frozen_string_literal: true

require "rails_helper"
require "nokogiri"

RSpec.describe "Release 4 titles and buyer copy", type: :request do
  EXPECTED_TITLES = {
    "/solutions/construction" => "Custom Construction Software Development | A'sTechware",
    "/solutions/legal" => "Custom Process Server Software Development | A'sTechware",
    "/solutions/logistics" => "Custom Route Planning & Driver App Development | A'sTechware",
    "/integrations/quickbooks-online" => "QuickBooks Online Integration Services | A'sTechware",
    "/integrations/fhir-ehr" => "FHIR & EHR Integration Services | A'sTechware",
    "/about" => "Our Team and Founder Ahmad Kamran | A'sTechware",
    "/reviews" => "Client Reviews and Software Projects | A'sTechware"
  }.freeze

  LEAKED_PHRASES = [
    "Explore adjacent services, industries, integrations, and case studies on the same topic.",
    "This logistics page stays",
    "separate QuickBooks books",
    "Extra duplicate-line rules stay proposed",
    "Do not promise a Mindbody",
    "Named tools keep their own detail pages",
    "Links go to industry pages we already ship",
    "We do not invent Gulf client logos",
    "This page is the buyer protection",
    "Migration engineering detail stays on the modernization page",
    "Cite a migration result",
    "Matching logic stays on the companion page",
    "Before/after (approved pattern)",
    "Reliability claims wait on the documented release test",
    "Approved testimonial appears in the quote section above",
    "Map rankings stay out of this page",
    "Dated time comparisons publish only when logged",
    "Absolute uptime claims stay out",
    "Endpoint performance numbers publish only",
    "wait for the separate scanned-plan article",
    "belong on the marketing automation service page",
    "belongs on the marketing industry page, not here",
    "Processor migration decisions stay on their own page",
    "Ongoing Stripe Connect work stays on the Stripe page",
    "Route changes that create the disputed stop belong on",
    "The GBP connection and review path sit on",
    "Staff-reported time savings are separate from a measured",
    "Time-saving claims wait until original measurement data",
    "A client confirmation and a file count appear here only",
    "Stripe Connect is named here because"
  ].freeze

  def title_fields(doc)
    {
      document: doc.at_css("title")&.text.to_s.strip,
      og: doc.at_css('meta[property="og:title"]')&.[]("content").to_s.strip,
      twitter: doc.at_css('meta[name="twitter:title"]')&.[]("content").to_s.strip
    }
  end

  EXPECTED_TITLES.each do |path, expected|
    it "emits one brand suffix for #{path} in document, Open Graph and Twitter titles" do
      get path
      expect(response).to have_http_status(:ok)

      fields = title_fields(Nokogiri::HTML(response.body))
      expect(fields[:document]).to eq(expected)
      expect(fields[:og]).to eq(expected)
      expect(fields[:twitter]).to eq(expected)
      expect(fields[:document]).not_to include("A'sTechware | A'sTechware")
    end
  end

  it "keeps the homepage title with a single intentional brand mention" do
    get "/"
    expect(response).to have_http_status(:ok)
    title = Nokogiri::HTML(response.body).at_css("title")&.text.to_s.strip
    expect(title).to include("A'sTechware")
    expect(title).not_to include("A'sTechware | A'sTechware")
  end

  it "does not leak instructional phrases on key public pages" do
    paths = EXPECTED_TITLES.keys + [
      "/",
      "/case-studies",
      "/gcc",
      "/how-we-derisk-projects",
      "/services/api-integrations",
      "/services/marketing-automation",
      "/solutions/marketing",
      "/solutions/b2b-saas",
      "/solutions/professional-services",
      "/solutions/wholesale-distribution",
      "/solutions/fitness-studios",
      "/solutions/healthcare",
      "/solutions/home-services",
      "/integrations/stripe",
      "/integrations/payment-gateway-migration",
      "/case-studies/serva-legal-process-serving",
      "/case-studies/ai-deal-analyzer",
      "/case-studies/vestra-payments",
      "/case-studies/golfpay360-tee-time-booking",
      "/case-studies/red-dragon-hvac",
      "/case-studies/eventvesta-ai-marketing",
      "/case-studies/instashowing-real-estate",
      "/case-studies/word-of-mouth-modernization",
      "/case-studies/restaurant-resource-rescue",
      "/case-studies/atp-pilates-platform",
      "/case-studies/brokerage-next-call-list",
      "/blogs/construction-estimating-automation",
      "/blogs/proof-of-service-app-photo-gps",
      "/blogs/google-business-profile-hvac-job-photos",
      "/blogs/ai-scribe-for-clinics-soap-notes"
    ]

    paths.uniq.each do |path|
      get path
      next unless response.successful?

      body = response.body
      LEAKED_PHRASES.each do |phrase|
        expect(body).not_to include(phrase), "#{path} still contains #{phrase.inspect}"
      end
    end
  end

  it "keeps delivered projects and sample workflows distinguishable on /case-studies" do
    get "/case-studies"
    expect(response).to have_http_status(:ok)
    body = response.body
    expect(body).to match(/client project/i).or match(/delivered/i)
    expect(body).to match(/sample/i).or match(/workflow example/i)
  end
end
