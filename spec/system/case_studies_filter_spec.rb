# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Case study filters", type: :system do
  before do
    local_driver = Rails.root.join(".local-dev/chromedriver")
    if local_driver.file? && local_driver.executable?
      Selenium::WebDriver::Chrome::Service.driver_path = proc { local_driver.to_s }
    end

    driven_by :selenium, using: :headless_chrome, screen_size: [1440, 900] do |options|
      options.add_argument("--no-sandbox")
      options.add_argument("--disable-dev-shm-usage")
    end
  end

  it "keeps the filters working after opening a card and going back" do
    visit "/case-studies"

    click_button "Legal"
    expect(page).to have_css("#client-projects .case-study-tile", count: 1, visible: :visible)
    expect(page).to have_content("How Serva turns a law firm")
    expect(page).to have_css("#workflow-examples .case-study-tile", count: 6, visible: :visible)
    expect(page).not_to have_css("#featured-client-projects", visible: :visible)

    click_link "How Serva turns a law firm"
    expect(page).to have_css("h1", text: "How Serva Legal turns an emailed instruction into a signed affidavit and invoice")

    page.go_back
    expect(page).to have_current_path(/industry=legal/, wait: 8)
    expect(page).to have_css("#client-projects .case-study-tile", count: 1, visible: :visible)

    click_button "Construction"
    expect(page).to have_css("#client-projects .case-study-tile", count: 1, visible: :visible)
    expect(page).to have_content("subcontract bills in the right QuickBooks")
    expect(page).not_to have_content("How Serva turns a law firm")
  end

  it "opens a filtered address already filtered" do
    visit "/case-studies?type=workflow&industry=legal"
    expect(page).to have_css("#workflow-examples .case-study-tile", count: 6, visible: :visible)
    expect(page).not_to have_css("#client-projects .case-study-tile", visible: :visible)
    expect(page).to have_content("Three months of records came back. Why can’t the demand go out?")
    expect(page).not_to have_content("How one contractor keeps three companies")
  end
end