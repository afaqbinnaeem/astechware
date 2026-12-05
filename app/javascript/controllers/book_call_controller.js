import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    pageSlug: String,
    cardType: String
  }

  track() {
    if (typeof window.gtag !== "function") return

    const params = new URLSearchParams(window.location.search)
    const payload = { page_slug: this.pageSlugValue }
    if (this.hasCardTypeValue && this.cardTypeValue) payload.card_type = this.cardTypeValue
    const source = params.get("utm_source")
    const campaign = params.get("utm_campaign")
    if (source) payload.utm_source = source
    if (campaign) payload.utm_campaign = campaign
    window.gtag("event", "book_call_click", payload)
  }
}
