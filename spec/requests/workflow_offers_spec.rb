# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Workflow reviews", type: :request do
  around do |example|
    ActionMailer::Base.deliveries.clear
    example.run
    FileUtils.rm_rf(Rails.root.join("tmp/contact_submissions"))
    ActionMailer::Base.deliveries.clear
  end

  it "shows four offer cards after the delivered projects" do
    get "/"
    body = response.body
    featured = body.index('id="featured-work"')
    offers = body.index('id="where-work-gets-stuck"')
    expect(featured).to be < offers
    expect(body).to include("Where does work get stuck?")
    expect(body).to include("Pick one task your team handles every week.")
    expect(body).to include("/solutions/construction#invoice-review")
    expect(body).to include("/solutions/private-clinics#clinic-review")
    expect(body).to include("/solutions/logistics#dispatch-review")
    expect(body).to include("/solutions/legal#intake-review")
    expect(body).not_to include("99%")
    expect(body).not_to include("client retention")
  end

  {
    "/solutions/private-clinics" => ["id=\"clinic-review\"", "Friday at 11", "Request my free clinic workflow review", "/contact?review=healthcare"],
    "/solutions/logistics" => ["id=\"dispatch-review\"", "Tuesday to Thursday", "Request my free dispatch review", "/contact?review=logistics"],
    "/solutions/legal" => ["id=\"intake-review\"", "three attachments", "Request my free process serving workflow review", "/contact?review=legal", "law-firm-inquiry-callbacks"]
  }.each do |path, phrases|
    it "shows the worksheet on #{path}" do
      get path
      phrases.each { |phrase| expect(response.body).to include(phrase) }
      expect(response.body).to include("Print this worksheet")
      expect(response.body).to include("Discuss a project")
    end
  end

  it "links the wider healthcare page to the clinic review" do
    get "/solutions/healthcare"
    expect(response.body).to include("/solutions/private-clinics#clinic-review")
  end

  it "drops the unsupported retention figure from the public pages" do
    ["/about", "/gcc"].each do |path|
      get path
      expect(response.body).not_to include("99%")
      expect(response.body).not_to include("client retention")
    end
    get "/llms.txt"
    expect(response.body).not_to include("99%")
  end

  it "accepts each review under its own label and keeps the campaign" do
    {
      "healthcare" => "Free clinic workflow review",
      "logistics" => "Free dispatch review",
      "legal" => "Free process serving workflow review"
    }.each do |key, label|
      post "/submit_form",
           params: {
             form: {
               name: "Amina",
               email: "amina@example.com",
               review: key,
               cover_letter: "The handoff between two people.",
               submission_id: SecureRandom.uuid,
               placement: "contact",
               utm_source: "outreach",
               utm_medium: "email",
               utm_campaign: "outbound_#{key}",
               landing_path: "/solutions/#{key == "healthcare" ? "private-clinics" : key}"
             }
           },
           headers: { "HTTP_REFERER" => "http://www.example.com/contact?review=#{key}" }
      expect(ActionMailer::Base.deliveries.last.subject).to eq("#{label} from the website")
      follow_redirect!
      expect(response.body).to include(%("industry":"#{key}"))
      expect(response.body).to include("outbound_#{key}")
      expect(response.body).not_to include("The handoff between two people.")
      ActionMailer::Base.deliveries.clear
    end
  end
end
