# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Guide publishing", type: :request do
  include ActiveSupport::Testing::TimeHelpers
  LIVE_GUIDES = {
    "ai-scribe-for-clinics-soap-notes" => "2026-11-29",
    "process-server-software-guide" => "2026-11-29",
    "construction-estimating-automation" => "2026-11-29",
    "automate-affidavit-of-service" => "2026-12-06",
    "multi-company-construction-software-quickbooks" => "2026-12-08",
    "route-planning-software-service-businesses" => "2026-12-10",
    "proof-of-service-app-photo-gps" => "2026-12-13",
    "google-business-profile-hvac-job-photos" => "2026-12-15",
    "home-service-business-automation" => "2026-12-17"
  }.freeze

  HELD_GUIDE = "reso-web-api-mls-integration"

  def sitemap_lastmod(body, slug)
    body[/#{Regexp.escape(slug)}<\/loc>\s*<lastmod>([^<]+)/, 1]
  end

  it "keeps the guides that were already public and their pinned dates" do
    travel_to Time.utc(2026, 12, 17, 12) do
      LIVE_GUIDES.each_key do |slug|
        get "/blogs/#{slug}"
        expect(response).to have_http_status(:ok), slug
      end

      get "/sitemap.xml"
      LIVE_GUIDES.each do |slug, date|
        expect(sitemap_lastmod(response.body, slug)).to eq(date), slug
      end
      expect(response.body).not_to include("/blogs/#{HELD_GUIDE}")
    end
  end

  it "keeps the next scheduled guide hidden the day before, on, and after its date" do
    [Date.new(2026, 12, 19), Date.new(2026, 12, 20), Date.new(2026, 12, 21)].each do |day|
      travel_to Time.utc(day.year, day.month, day.day, 12) do
        get "/blogs/#{HELD_GUIDE}"
        expect(response).to have_http_status(:not_found), day.to_s

        get "/blogs"
        expect(response.body).not_to include(HELD_GUIDE)

        get "/blogs?q=reso"
        expect(response.body).not_to include(HELD_GUIDE)

        get "/sitemap.xml"
        expect(response.body).not_to include(HELD_GUIDE)
        expect(sitemap_lastmod(response.body, "home-service-business-automation")).to eq("2026-12-17")
      end
    end
  end

  it "publishes one approved guide on its date without moving the others" do
    stub_const("ApplicationHelper::BLOG_HELD_SLUGS", ApplicationHelper::BLOG_HELD_SLUGS - [HELD_GUIDE])

    travel_to Time.utc(2026, 12, 19, 12) do
      get "/blogs/#{HELD_GUIDE}"
      expect(response).to have_http_status(:not_found)
    end

    travel_to Time.utc(2026, 12, 20, 12) do
      get "/blogs/#{HELD_GUIDE}"
      expect(response).to have_http_status(:ok)

      get "/sitemap.xml"
      expect(sitemap_lastmod(response.body, HELD_GUIDE)).to eq("2026-12-20")
      expect(sitemap_lastmod(response.body, "automate-affidavit-of-service")).to eq("2026-12-06")
      expect(sitemap_lastmod(response.body, "multi-company-construction-software-quickbooks")).to eq("2026-12-08")
    end
  end

  it "leaves a guide with no pinned date unpublished" do
    helper = Object.new.extend(ApplicationHelper)
    expect(helper.blog_article_published?(slug: "a-guide-added-after-the-pin")).to be(false)
    expect(helper.blog_publish_date(slug: "home-service-business-automation")).to eq(Date.new(2026, 12, 17))
  end

  it "moves sitemap lastmod and dateModified when an article has an editorial date" do
    stub_const(
      "ApplicationHelper::BLOG_EDITORIAL_UPDATED_ON",
      { "home-service-business-automation" => Date.new(2026, 12, 18) }
    )

    travel_to Time.utc(2026, 12, 18, 12) do
      get "/sitemap.xml"
      expect(sitemap_lastmod(response.body, "home-service-business-automation")).to eq("2026-12-18")
      expect(sitemap_lastmod(response.body, "automate-affidavit-of-service")).to eq("2026-12-06")

      get "/blogs/home-service-business-automation"
      expect(response.body).to include('"datePublished":"2026-12-17"')
      expect(response.body).to include('"dateModified":"2026-12-18"')
    end
  end
end
