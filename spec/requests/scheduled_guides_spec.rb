# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Date-based guide publishing", type: :request do
  include ActiveSupport::Testing::TimeHelpers

  SCHEDULED = [
    {
      slug: "subcontractor-invoice-checks-before-quickbooks",
      at: Time.utc(2026, 12, 21),
      source: "/solutions/construction",
      text: "Check a bill against the remaining subcontract balance",
      category: "construction",
      query: "subcontractor"
    },
    {
      slug: "vacation-rental-trash-service-calendar",
      at: Time.utc(2026, 12, 23),
      source: "/blogs/route-planning-software-service-businesses",
      text: "Use the seven-day scheduling example",
      category: "logistics",
      query: "checkout"
    },
    {
      slug: "process-serving-software-migration-checklist",
      at: Time.utc(2026, 12, 28),
      source: "/blogs/process-server-software-guide",
      text: "Try the process serving migration checklist",
      category: "legal",
      query: "spreadsheets"
    },
    {
      slug: "ai-receptionist-for-clinics",
      at: Time.utc(2026, 12, 30),
      source: "/blogs/ai-scribe-for-clinics-soap-notes",
      text: "See how to test an AI receptionist",
      category: "private-clinics",
      query: "receptionist"
    },
    {
      slug: "scanned-construction-plans-estimate-review",
      at: Time.utc(2027, 1, 4),
      source: "/blogs/construction-estimating-automation",
      text: "Trace a duplicate across three sheets",
      category: "construction",
      query: "duplicate"
    },
    {
      slug: "client-intake-automation-professional-services",
      at: Time.utc(2027, 1, 7),
      source: "/solutions/professional-services",
      text: "See how to assign an incoming request",
      category: "legal",
      query: "PDF"
    },
    {
      slug: "athenahealth-booking-sync-conflicts",
      at: Time.utc(2027, 1, 11),
      source: "/integrations/fhir-ehr",
      text: "Test a booking conflict before rollout",
      category: "private-clinics",
      query: "athenahealth"
    },
    {
      slug: "offline-driver-app-route-change-test",
      at: Time.utc(2027, 1, 14),
      source: "/blogs/proof-of-service-app-photo-gps",
      text: "Try a three-stop offline route test",
      category: "logistics",
      query: "offline"
    }
  ].freeze

  def sitemap_lastmod(body, slug)
    body[/#{Regexp.escape(slug)}<\/loc>\s*<lastmod>([^<]+)/, 1]
  end

  it "publishes each scheduled guide at midnight UTC and keeps the others dated" do
    SCHEDULED.each do |guide|
      date = guide[:at].to_date.iso8601
      travel_to guide[:at] - 1.second do
        get "/blogs/#{guide[:slug]}"
        expect(response).to have_http_status(:not_found), guide[:slug]
        expect(response.headers["Cache-Control"]).to eq("no-store")

        get guide[:source]
        expect(response.body).not_to include("/blogs/#{guide[:slug]}")

        get "/blogs?category=#{guide[:category]}"
        expect(response.body).not_to include(guide[:slug])

        get "/sitemap.xml"
        expect(response.body).not_to include(guide[:slug])
        expect(sitemap_lastmod(response.body, "home-service-business-automation")).to eq("2026-12-17")
      end

      travel_to guide[:at] do
        get "/blogs/#{guide[:slug]}"
        expect(response).to have_http_status(:ok), guide[:slug]
        expect(response.headers["Cache-Control"]).to include("public")
        expect(response.headers["Cache-Control"]).to include("max-age=")

        get guide[:source]
        expect(response.body).to include(guide[:text])
        expect(response.body).to include("/blogs/#{guide[:slug]}")

        get "/blogs?category=#{guide[:category]}"
        expect(response.body).to include(guide[:slug])

        get "/blogs?q=#{CGI.escape(guide[:query])}"
        expect(response.body).to include(guide[:slug])

        get "/sitemap.xml"
        expect(sitemap_lastmod(response.body, guide[:slug])).to eq(date)
        expect(sitemap_lastmod(response.body, "home-service-business-automation")).to eq("2026-12-17")
        expect(sitemap_lastmod(response.body, "automate-affidavit-of-service")).to eq("2026-12-06")
      end

      travel_to guide[:at] + 1.second do
        get "/blogs/#{guide[:slug]}"
        expect(response).to have_http_status(:ok), guide[:slug]
      end

      next unless guide[:slug] == "subcontractor-invoice-checks-before-quickbooks"

      travel_to guide[:at] + 1.hour do
        get "/blogs/#{guide[:slug]}"
        max_age = response.headers["Cache-Control"][/max-age=(\d+)/, 1].to_i
        expect(max_age).to be_between(1, 23.hours.to_i)
      end
    end
  end

  it "keeps the clinic fallback when the receptionist guide goes live" do
    travel_to Time.utc(2026, 12, 29, 23, 59, 59) do
      get "/blogs/ai-scribe-for-clinics-soap-notes"
      expect(response.body).to include("/solutions/private-clinics")
      expect(response.body).not_to include("/blogs/ai-receptionist-for-clinics")
    end

    travel_to Time.utc(2026, 12, 30) do
      get "/blogs/ai-receptionist-for-clinics"
      expect(response).to have_http_status(:ok)

      get "/blogs/ai-scribe-for-clinics-soap-notes"
      expect(response.body).to include("/solutions/private-clinics")
      expect(response.body).to include("See how to test an AI receptionist")

      get "/sitemap.xml"
      expect(sitemap_lastmod(response.body, "ai-scribe-for-clinics-soap-notes")).to eq("2026-11-29")
    end
  end

  it "keeps a held guide hidden after its date and an undated draft unpublished" do
    travel_to Time.utc(2026, 12, 21, 12) do
      get "/blogs/reso-web-api-mls-integration"
      expect(response).to have_http_status(:not_found)
      expect(response.headers["Cache-Control"]).to eq("no-store")
    end

    helper = Object.new.extend(ApplicationHelper)
    expect(helper.blog_article_published?(slug: "added-without-a-date")).to be(false)
  end
end
