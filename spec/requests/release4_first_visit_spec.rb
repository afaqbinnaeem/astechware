# frozen_string_literal: true

require "rails_helper"
require "nokogiri"

RSpec.describe "Release 4 first visit and layout", type: :request do
  it "renders verified contractor proof after the homepage CTAs and before the industry catalogue" do
    get "/"
    expect(response).to have_http_status(:ok)
    body = response.body

    expect(body).to include("One contractor runs three companies on one platform")
    expect(body).to include("See the contractor project")
    expect(body).to include('id="featured-work"')

    verified_at = body.index("hero-verified-result")
    featured_at = body.index('id="featured-work"')
    logos_at = body.index('id="astechware_logos"')
    industries_at = body.index('id="industries-we-serve"')

    expect(verified_at).to be < logos_at
    expect(logos_at).to be < featured_at
    expect(featured_at).to be < industries_at
  end

  it "offers book and project-message actions on contact with a sticky-safe form target" do
    get "/contact"
    expect(response).to have_http_status(:ok)
    doc = Nokogiri::HTML(response.body)

    expect(response.body).to include("Book a 30-minute call")
    expect(response.body).to include("Send a project message")
    expect(doc.at_css('a[href="#contact_us"]')).to be_present
    expect(doc.at_css("#contact_us #contact-form-heading")).to be_present
  end

  %w[construction healthcare logistics legal].each do |key|
    it "uses the free-conversation offer wording for ?review=#{key}" do
      get "/contact", params: { review: key }
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Bring one recurring task to a free conversation")
      expect(response.body).to include("we’ll suggest one change your team can try")
        .or include("we'll suggest one change your team can try")
    end
  end

  it "keeps blog hero artwork contain-friendly and category outside the image overlay" do
    css = Rails.root.join("app/assets/stylesheets/style.css").read
    expect(css).to include("aspect-ratio: 1200 / 630")
    expect(css).to include("object-fit: contain")

    layout = Rails.root.join("app/views/blogs/_blog_post_layout.html.erb").read
    expect(layout).not_to include("position-absolute top-0 start-0")
    expect(layout).to include("blog-badge")
  end
end
