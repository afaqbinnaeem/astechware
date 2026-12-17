import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    pageSlug: String,
    cardType: String
  }

  track(event) {
    if (event) event.bookCallTracked = true
    if (typeof window.gtag !== "function") return

    const stored = window.astechCampaign || {}
    const payload = { page_slug: this.pageSlugValue || window.location.pathname.replace(/^\//, "") || "home" }
    if (this.hasCardTypeValue && this.cardTypeValue) payload.card_type = this.cardTypeValue
    ;["utm_source", "utm_medium", "utm_campaign", "landing_path"].forEach((key) => {
      if (stored[key]) payload[key] = stored[key]
    })
    window.gtag("event", "book_call_click", payload)
  }
}
