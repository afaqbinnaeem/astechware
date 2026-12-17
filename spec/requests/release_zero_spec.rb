# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 0 website fixes", type: :request do
  include ActiveSupport::Testing::TimeHelpers
  def project_params(submission_id, **extra)
    {
      form: {
        name: "Amina",
        email: "amina@example.com",
        need_type: "Integrations",
        cover_letter: "We need the same job written up once.",
        submission_id: submission_id,
        placement: "home",
        utm_source: "linkedin",
        utm_medium: "dm",
        utm_campaign: "outbound_construction",
        landing_path: "/solutions/construction"
      }.merge(extra)
    }
  end

  around do |example|
    ActionMailer::Base.deliveries.clear
    example.run
    FileUtils.rm_rf(Rails.root.join("tmp/contact_submissions"))
    ActionMailer::Base.deliveries.clear
  end

  it "uses one id per form and points booking words at the calendar" do
    travel_to Time.utc(2026, 12, 17, 12) do
    get "/"
    expect(response.body).to include('id="home_email"')
    expect(response.body).to include('id="newsletter_email"')
    expect(response.body).not_to include('id="form_email"')
    expect(response.body).to include("private-clinic-booking-scribe")
    expect(response.body).not_to include("court-ready")
    expect(response.body).to include("https://calendly.com/ahmadkamran/new-meeting")
    expect(response.body).to include("enterprise-cta-btn")
    expect(response.body).to match(/enterprise-cta-btn[^>]*>Discuss a project</)

    get "/solutions/legal"
    expect(response.body).to include("law-firm-inquiry-callbacks")
    expect(response.body).not_to include("client-intake-automation-professional-services")
    expect(response.body).to include("Discuss a project")

    get "/blogs/ai-scribe-for-clinics-soap-notes"
    expect(response.body).not_to include("/blogs/ai-receptionist-for-clinics")
    expect(response.body).to include("/solutions/private-clinics")
    end
  end

  it "sends one project enquiry per submission id and records the campaign" do
    submission_id = SecureRandom.uuid
    2.times do
      post "/submit_form", params: project_params(submission_id), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    end

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    mail = ActionMailer::Base.deliveries.last
    expect(mail.subject).to eq("Project enquiry from the website")
    expect(mail.body.encoded).to include("outbound_construction")

    follow_redirect!
    expect(response.body).to include("lead-event")
    expect(response.body).to include("lead_type")
    expect(response.body).to include("outbound_construction")
    expect(response.body.scan("id=\"lead-event\"").size).to eq(1)

    get "/"
    expect(response.body).not_to include("lead-event")
  end

  it "sends a later message with a new submission id" do
    post "/submit_form", params: project_params(SecureRandom.uuid), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    post "/submit_form", params: project_params(SecureRandom.uuid), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries.size).to eq(2)
  end

  it "does not count a newsletter signup as a project lead" do
    post "/submit_form", params: {
      form: {
        reason: "Newsletter",
        name: "Newsletter Subscriber",
        email: "reader@example.com",
        company_name: "",
        cover_letter: "Newsletter signup",
        submission_id: SecureRandom.uuid
      }
    }, headers: { "HTTP_REFERER" => "http://www.example.com/" }

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    expect(ActionMailer::Base.deliveries.last.subject).to eq("Newsletter signup from the website")
    follow_redirect!
    expect(response.body).not_to include("lead-event")
  end

  it "keeps the message after a send failure and allows a new attempt" do
    submission_id = SecureRandom.uuid
    allow(ContactFormMailer).to receive(:submit_contact_form).and_raise(Net::SMTPServerBusy)

    post "/submit_form", params: project_params(submission_id), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries).to be_empty

    follow_redirect!
    expect(response.body).to include("We need the same job written up once.")
    expect(response.body).not_to include("lead-event")

    allow(ContactFormMailer).to receive(:submit_contact_form).and_call_original
    post "/submit_form", params: project_params(submission_id), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries.size).to eq(1)
  end

  it "does not send a second copy when the first attempt is still unfinished" do
    submission_id = SecureRandom.uuid
    directory = Rails.root.join("tmp/contact_submissions")
    FileUtils.mkdir_p(directory)
    File.write(directory.join(submission_id), "reserved")

    expect(ContactSubmission.reserve(submission_id)).to eq(:uncertain)
  end

  it "gives the next form a new id when an earlier attempt was left unfinished" do
    stuck = SecureRandom.uuid
    directory = Rails.root.join("tmp/contact_submissions")
    FileUtils.mkdir_p(directory)
    File.write(directory.join(stuck), "reserved")

    post "/submit_form", params: project_params(stuck), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries).to be_empty

    follow_redirect!
    fresh = response.body[/id="home_submission_id"[^>]*value="([^"]+)"/, 1] ||
            response.body[/value="([^"]+)"[^>]*id="home_submission_id"/, 1]
    expect(fresh).to match(/\A[0-9a-f-]{36}\z/i)
    expect(fresh).not_to eq(stuck)

    post "/submit_form", params: project_params(fresh), headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries.size).to eq(1)
  end

  it "lets only one of two simultaneous reservations send" do
    submission_id = SecureRandom.uuid
    results = Queue.new
    threads = Array.new(2) do
      Thread.new do
        reservation = ContactSubmission.reserve(submission_id)
        if reservation.is_a?(ContactSubmission)
          reservation.complete
          results << :sent
        else
          results << reservation
        end
      end
    end
    threads.each(&:join)
    expect([results.pop, results.pop]).to contain_exactly(:sent, :duplicate)
  end

  it "rejects an address that is not an email and a campaign value that contains one" do
    post "/submit_form", params: project_params(SecureRandom.uuid, email: "not-an-email", utm_source: "person@example.com"),
                         headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries).to be_empty

    post "/submit_form", params: project_params(SecureRandom.uuid, utm_source: "person@example.com"),
                         headers: { "HTTP_REFERER" => "http://www.example.com/" }
    expect(ActionMailer::Base.deliveries.size).to eq(1)
    expect(ActionMailer::Base.deliveries.last.body.encoded).not_to include("person@example.com")
  end

  it "drops sensitive query values instead of storing them on the enquiry" do
    post "/submit_form", params: {
      form: project_params(SecureRandom.uuid)[:form].merge(
        landing_path: "/solutions/construction?email=person@example.com&prospect_id=prospect-77",
        utm_campaign: "outbound_construction",
        prospect_id: "prospect-77",
        gclid: "click-secret",
        email_address: "person@example.com"
      )
    }, headers: { "HTTP_REFERER" => "http://www.example.com/?email=person@example.com" }

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    body = ActionMailer::Base.deliveries.last.body.encoded
    expect(body).to include("outbound_construction")
    expect(body).not_to include("person@example.com")
    expect(body).not_to include("prospect-77")
    expect(body).not_to include("click-secret")
    expect(body).not_to include("/solutions/construction?")

    follow_redirect!
    expect(response.body).to include("outbound_construction")
    expect(response.body).not_to include("person@example.com")
    expect(response.body).not_to include("prospect-77")
    expect(response.body).not_to include("click-secret")
  end

  it "removes old accepted submission records and keeps a reserved one" do
    directory = Rails.root.join("tmp/contact_submissions")
    FileUtils.mkdir_p(directory)
    old_accepted = directory.join(SecureRandom.uuid)
    old_reserved = directory.join(SecureRandom.uuid)
    File.write(old_accepted, "accepted")
    File.write(old_reserved, "reserved")
    old = Time.now - 15.days
    File.utime(old, old, old_accepted)
    File.utime(old, old, old_reserved)

    ContactSubmission.prune(directory)

    expect(old_accepted).not_to exist
    expect(File.read(old_reserved)).to eq("reserved")
  end
end
