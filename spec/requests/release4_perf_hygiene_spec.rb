# frozen_string_literal: true

require "rails_helper"
require "nokogiri"

RSpec.describe "Release 4 performance and search hygiene", type: :request do
  it "does not inject rack-mini-profiler markup on public HTML" do
    get "/"
    expect(response).to have_http_status(:ok)
    body = response.body
    expect(body).not_to include("rack-mini-profiler")
    expect(body).not_to include("mini-profiler")
    expect(body).not_to include("/mini-profiler-resources")
  end

  it "returns 410 for legacy mini-profiler resource paths" do
    get "/mini-profiler-resources/results"
    expect(response.status).to eq(410)
  end

  it "does not load Testly or duplicate importmap shims on the homepage" do
    get "/"
    expect(response).to have_http_status(:ok)
    body = response.body
    expect(body).not_to include("cdn.testly.com")

    shim_count = body.scan(%r{es-module-shims}).length
    expect(shim_count).to be <= 2 # script src + optional map reference

    application_imports = body.scan(%r{import\s+"application"}).length
    expect(application_imports).to eq(1)
  end

  it "loads Slick only on templates that opt in" do
    get "/"
    expect(response.body).to include("slick.min.js")

    get "/contact"
    expect(response).to have_http_status(:ok)
    expect(response.body).not_to include("slick.min.js")
  end

  it "keeps a single canonical and one page H1 on construction" do
    get "/solutions/construction"
    expect(response).to have_http_status(:ok)
    doc = Nokogiri::HTML(response.body)
    expect(doc.css('link[rel="canonical"]').length).to eq(1)
    expect(doc.css("h1[data-page-h1]").length).to eq(1)
  end

  it "resolves the previous legal case-study route to Serva" do
    get "/case-studies/flss-legal-process-serving"
    expect(response).to have_http_status(:redirect)
    expect(response.redirect_url).to include("/case-studies/serva-legal-process-serving")
  end

  it "declares logo intrinsic dimensions in the header markup" do
    get "/"
    expect(response.body).to include('width="120"')
    expect(response.body).to include('height="66"')
    expect(response.body).to include("site-logo")
  end
end
