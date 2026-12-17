# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Release 6 company facts and reviews", type: :request do
  it "presents confirmed About leadership and company totals" do
    get "/about"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Who builds your software?")
    expect(response.body).to include("Ahmad Kamran founded A’sTechware in 2022").or include("Ahmad Kamran founded A&apos;sTechware in 2022").or include("founded A")
    expect(response.body).to include("Lahore")
    expect(response.body).to include("Wyoming")
    expect(response.body).to include("25–30")
    expect(response.body).to include("35+")
    expect(response.body).to include("30+")
    expect(response.body).to include("Germany")
    expect(response.body).to include("Based in Lahore")
    expect(response.body).to include("Saba Mehmood")
    expect(response.body).to include("Follow a contractor")
    expect(response.body).to include("construction-management-platform")
    expect(response.body).not_to match(/from Wyoming/i)
    expect(response.body).to match(/registered in Wyoming/i)
    expect(response.body).not_to include("20–25")
    expect(response.body).not_to include("99%")
    expect(response.body).not_to include("ISO 27001")
    expect(response.body).not_to include("SOC 2")
  end

  it "keeps Organization schema employee range at 25–30 with Germany served" do
    get "/"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include('"minValue":25')
    expect(response.body).to include('"maxValue":30')
    expect(response.body).to include("Germany")
    expect(response.body).not_to include('"maxValue":25')
  end

  it "keeps homepage SEO and H1 snapshot intact" do
    get "/"
    expect(response.body).to match(/data-page-h1/)
    expect(response.body).to include("Book a 30-min call")
    expect(response.body).to match(/See the work we(&#39;|&apos;|')ve delivered/)
    expect(response.body).to include("hero-industry-stage")
  end

  it "presents source-honest reviews with one Zach quotation" do
    get "/reviews"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("What clients say about working with us")
    expect(response.body).to include("See how Shoreline manages rental property visits")
    expect(response.body).to include("View A’sTechware on Clutch").or include("View A&apos;sTechware on Clutch")
    expect(response.body).to include("Tell us what your team needs to change").or include("Have a similar project in mind?")
    expect(response.body).not_to include("Ready to become our next 5-star review?")
    expect(response.body).not_to include("We would not have been able to scale past our current number of customers")
    expect(response.body).to include("outstanding partners")
    expect(response.body).to include("100% over two years")
    expect(response.body).to include("not presented here as proof")
    expect(response.body).to include("shoreline-waste-logistics")
  end

  it "scopes HIPAA wording to the clinic engagement" do
    get "/case-studies/private-clinic-booking-scribe"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("HIPAA requirements")
    expect(response.body).to include("Providers review and approve notes before they reach athenahealth")
  end
end
