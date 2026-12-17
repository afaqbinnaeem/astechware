# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Construction invoice review", type: :request do
  around do |example|
    ActionMailer::Base.deliveries.clear
    example.run
    FileUtils.rm_rf(Rails.root.join("tmp/contact_submissions"))
    ActionMailer::Base.deliveries.clear
  end

  it "shows the worked example under the contractor project" do
    get "/solutions/construction"
    expect(response.body).to include('id="invoice-review"')
    expect(response.body).to include("Free invoice workflow review")
    expect(response.body).to include("$100,000")
    expect(response.body).to include("$1,500 over")
    expect(response.body).to include("excludes tax, retainage and credits")
    expect(response.body).to include("/contact?review=construction")
    expect(response.body).to include("Discuss a project")
    expect(response.body).to include("/case-studies/construction-management-platform")
    expect(response.body).to include('data-offer="construction"')
    expect(response.body).not_to include("/blogs/subcontractor-invoice-checks-before-quickbooks")

    get "/integrations/quickbooks-online"
    expect(response.body).to include("/blogs/multi-company-construction-software-quickbooks")

    get "/blogs/multi-company-construction-software-quickbooks"
    expect(response.body).not_to include("Read the subcontractor invoice checklist")

    get "/case-studies/construction-management-platform"
    expect(response.body).to include("/solutions/construction#invoice-review")
  end

  it "preselects the review and does not ask for a service twice" do
    get "/contact?review=construction"
    expect(response.body).to include("Free invoice workflow review")
    expect(response.body).to include("Which step takes the most time when a bill arrives?")
    expect(response.body).to include("Please leave out names, invoices, patient details, case records and passwords.")
    expect(response.body).to include("Discuss a project instead")
    expect(response.body).to include('name="form[review]"')
    expect(response.body).not_to include('id="contact_need_type"')
    expect(response.body).to include('data-review="construction"')
    expect(response.body).not_to include("written scope")
    expect(response.body).to include("One conversation about this process")
  end

  it "accepts the review under the server label and records the industry once" do
    post "/submit_form",
         params: {
           form: {
             name: "Amina",
             email: "amina@example.com",
             review: "construction",
             need_type: "Something else",
             cover_letter: "Matching the bill to the right company takes the longest.",
             submission_id: SecureRandom.uuid,
             placement: "contact",
             utm_source: "linkedin",
             utm_medium: "dm",
             utm_campaign: "outbound_construction",
             landing_path: "/solutions/construction"
           }
         },
         headers: { "HTTP_REFERER" => "http://www.example.com/contact?review=construction" }

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    mail = ActionMailer::Base.deliveries.last
    expect(mail.subject).to eq("Free invoice workflow review from the website")
    expect(mail.body.encoded).to include("Free invoice workflow review")
    expect(mail.body.encoded).not_to include("Something else")
    expect(mail.body.encoded).to include("outbound_construction")

    follow_redirect!
    expect(response.body).to include("We received your Free invoice workflow review request")
    expect(response.body).to include('"industry":"construction"')
    expect(response.body).not_to include("Matching the bill to the right company")
  end

  it "keeps the message and asks before sending an unavailable review as a project" do
    post "/submit_form",
         params: {
           form: {
             name: "Amina",
             email: "amina@example.com",
             review: "retired",
             cover_letter: "The bill check is the slow step.",
             submission_id: SecureRandom.uuid,
             placement: "contact"
           }
         },
         headers: { "HTTP_REFERER" => "http://www.example.com/contact?review=retired" }

    expect(ActionMailer::Base.deliveries).to be_empty
    follow_redirect!
    expect(response.body).to include("That review is not available")
    expect(response.body).to include("The bill check is the slow step.")
    expect(response.body).to include('id="contact_need_type"')

    submission_id = response.body[/id="contact_submission_id"[^>]*value="([^"]+)"/, 1] ||
                    response.body[/value="([^"]+)"[^>]*id="contact_submission_id"/, 1]
    post "/submit_form",
         params: {
           form: {
             name: "Amina",
             email: "amina@example.com",
             need_type: "Integrations",
             cover_letter: "The bill check is the slow step.",
             submission_id: submission_id,
             placement: "contact"
           }
         },
         headers: { "HTTP_REFERER" => "http://www.example.com/contact" }

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    expect(ActionMailer::Base.deliveries.last.subject).to eq("Project enquiry from the website")
  end
end
