import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["typeButton", "industryButton", "card", "featured", "section", "empty"]

  connect() {
    const params = new URLSearchParams(window.location.search)
    this.type = params.get("type") || "all"
    this.industry = params.get("industry") || "all"
    this.apply()
    this.copyUtmOntoStudyLinks()
  }

  selectType(event) {
    event.preventDefault()
    this.type = event.currentTarget.dataset.filter || "all"
    this.persist()
    this.apply()
  }

  selectIndustry(event) {
    event.preventDefault()
    this.industry = event.currentTarget.dataset.industry || "all"
    this.persist()
    this.apply()
  }

  persist() {
    const url = new URL(window.location.href)
    if (this.type === "all") url.searchParams.delete("type")
    else url.searchParams.set("type", this.type)
    if (this.industry === "all") url.searchParams.delete("industry")
    else url.searchParams.set("industry", this.industry)
    if (window.Turbo && window.Turbo.session && window.Turbo.session.history) {
      window.Turbo.session.history.replace(url)
    } else {
      const state = window.history.state || {}
      window.history.replaceState(state, "", url)
    }
  }

  apply() {
    this.paint(this.typeButtonTargets, "filter", this.type)
    this.paint(this.industryButtonTargets, "industry", this.industry)

    const filtering = this.type !== "all" || this.industry !== "all"
    if (this.hasFeaturedTarget) this.featuredTarget.classList.toggle("is-hidden", filtering)

    this.cardTargets.forEach((card) => {
      const typeOk = this.type === "all" || card.dataset.filterType === this.type
      const industryOk = this.industry === "all" || card.dataset.industry === this.industry
      card.classList.toggle("is-hidden", !(typeOk && industryOk))
    })

    this.sectionTargets.forEach((section) => {
      const visible = section.querySelectorAll(".case-study-tile:not(.is-hidden)").length
      section.classList.toggle("is-hidden", visible === 0)
    })

    if (this.hasEmptyTarget) {
      const anyCard = this.cardTargets.some((card) => !card.classList.contains("is-hidden"))
      this.emptyTarget.classList.toggle("d-none", anyCard || !filtering)
    }
  }

  paint(buttons, attr, current) {
    buttons.forEach((btn) => {
      const on = btn.dataset[attr] === current
      btn.classList.toggle("btn-primary", on)
      btn.classList.toggle("btn-outline-primary", !on)
      btn.classList.toggle("is-active", on)
      btn.setAttribute("aria-pressed", on ? "true" : "false")
    })
  }

  copyUtmOntoStudyLinks() {
    const current = new URLSearchParams(window.location.search)
    const keys = ["utm_source", "utm_medium", "utm_campaign", "utm_content", "utm_term"]
    const present = keys.filter((key) => current.get(key))
    if (!present.length) return

    this.element.querySelectorAll('a[href*="/case-studies/"]').forEach((link) => {
      const url = new URL(link.getAttribute("href"), window.location.origin)
      present.forEach((key) => {
        if (!url.searchParams.get(key)) url.searchParams.set(key, current.get(key))
      })
      link.setAttribute("href", `${url.pathname}${url.search}${url.hash}`)
    })
  }
}
