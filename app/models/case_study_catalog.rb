# frozen_string_literal: true

# Single source of truth for case study SEO metadata and slugs.
# Used by HomeController#case_study and SitemapController.
class CaseStudyCatalog
  CATALOG = {
    "medical-voice-ai" => {
      title: "From Booking to a Provider-Approved Note",
      description: "How a private clinic group books visits and drafts SOAP notes for the provider to approve before they reach athenahealth, with checked diagnosis codes.",
      keywords: "healthcare AI, medical voice automation, AI medical scribe, athenahealth, private clinic software, case study",
      quote_name: nil
    },
    "flss-legal-process-serving" => {
      title: "Serva Legal Affidavits and Invoices",
      description: "How Serva Legal turns an emailed instruction into a signed affidavit and invoice: GPS proof, reviewed server notes, and tax rules coded by province.",
      keywords: "Serva Legal, process serving software, affidavit of service, legal operations automation, process serving SaaS, case study",
      quote_name: nil
    },
    "ai-deal-analyzer" => {
      title: "AI Real Estate Deal Analyzer",
      description: "How we built an AI deal analyzer from property address to offer price in minutes: deterministic Python numbers plus a Claude explanation layer.",
      keywords: "real estate AI, investment analysis automation, real estate software, property analysis automation, case study",
      quote_name: nil
    },
    "shoreline-waste-logistics" => {
      title: "Route & Proof-of-Service Platform",
      description: "How we built route planning and proof-of-service for Shoreline Waste: dispatch, geospatial routing, and completion evidence for hauling ops.",
      keywords: "logistics automation, trucking dispatch software, route optimization, fleet management, waste logistics, case study",
      quote_name: "Zach Marion"
    },
    "vestra-payments" => {
      title: "Marketplace Split Payments Platform",
      description: "How we built automated split payouts for a PropTech marketplace: ledger-first accounting, Stripe Connect, and idempotent settlement that scales.",
      keywords: "marketplace payments, split payouts, Stripe Connect, payment settlement, fintech engineering, case study",
      quote_name: "Nathan"
    },
    "zofi-cash-fintech" => {
      title: "Earned Wage Access App",
      description: "How we built an earned wage access app with automated repayment: real-time accruals, safe-to-withdraw limits, and payroll settlement files that balance.",
      keywords: "earned wage access, payroll settlement automation, fintech software development, case study",
      quote_name: nil
    },
    "golfpay360-saas" => {
      title: "Golf Booking & Payments Platform",
      description: "How we built tee-time booking and payments for golf courses: high-concurrency booking, Stripe Terminal, plus Clover and Square POS integrations.",
      keywords: "golf booking software, tee time booking, Stripe Terminal, POS integration, multi-tenant SaaS, case study",
      quote_name: "Dale Merritt"
    },
    "red-dragon-hvac" => {
      title: "HVAC Marketing Automation",
      description: "How we turned HVAC job photos into Google posts: field proof capture, manager approval, and local SEO publishing for a home services company.",
      keywords: "HVAC marketing automation, field service software, local SEO automation, Google Business Profile, case study",
      quote_name: nil
    },
    "eventvesta-ai-marketing" => {
      title: "AI Marketing Workflow Platform",
      description: "How we built AI drafts for posts and ads with approvals for an events marketing team: Meta and Google campaigns with human guardrails built in.",
      keywords: "AI marketing automation, event marketing software, workflow automation, Meta ads automation, case study",
      quote_name: nil
    },
    "instashowing-real-estate" => {
      title: "Showings, Offers and Signatures Together",
      description: "How InstaShowing keeps a listing's showings, offers and signatures together, from the seller's approval through the version sent out for signature.",
      keywords: "real estate software, property showing automation, offer management, InstaShowing, case study",
      quote_name: "Joseph Chiavatti"
    },
    "word-of-mouth-modernization" => {
      title: "Legacy Platform Modernization",
      description: "How we modernized a legacy marketplace without downtime: Strangler Fig cutovers from PHP/jQuery to a headless React and Node.js production stack.",
      keywords: "platform modernization, legacy software modernization, marketplace transformation, zero downtime migration, case study",
      quote_name: nil
    },
    "restaurant-resource-rescue" => {
      title: "Hard-to-Find Parts, Made Searchable",
      description: "How Restaurant Resource made hard-to-find parts searchable while supplier stock kept changing: a dedicated search index and a stabilized order platform.",
      keywords: "marketplace search, Meilisearch, restaurant equipment parts, inventory search, case study",
      quote_name: "Brianne Harvey"
    },
    "construction-management-platform" => {
      title: "From an Estimate Line to a Paid Subcontract",
      description: "How a Las Vegas contractor runs estimates, subcontracts, bills and payments for three companies from one login, each with its own QuickBooks.",
      keywords: "construction software, construction management platform, QuickBooks integration, subcontract automation, case study",
      quote_name: nil
    },
    "atp-pilates-platform" => {
      title: "Studio Booking and Guided Practice",
      description: "How ATP connected studio booking with guided Pilates practice between classes, plus a studio dashboard that publishes content on an explicit save.",
      keywords: "ATP, Pilates studio software, fitness booking app, AI instructor, React Native, Next.js, case study",
      quote_name: nil
    },
    "shipper-order-to-pick" => {
      title: "A Shipper File the Warehouse Can Pick",
      description: "How we'd turn a shipper's order file the warehouse cannot pick into one it can, over CSV or EDI, using sample data. Case conversions stay with that shipper.",
      keywords: "3PL software, warehouse order mapping, EDI 940, fulfillment workflow, case study",
      quote_name: nil
    },
    "medical-records-completeness" => {
      title: "Medical Records That Arrive Incomplete",
      description: "How we'd track received and complete separately when a provider returns a partial records packet, so the demand team can see what is still missing.",
      keywords: "personal injury law software, medical records request, Filevine, legal workflow, case study",
      quote_name: nil
    },
    "rolloff-weight-charge" => {
      title: "Roll-off Swaps and Weight Charges",
      description: "How we'd trace a roll-off swap from the driver's container scan and scale ticket to the weight and rental-day charges on the customer's invoice.",
      keywords: "roll-off software, waste hauling billing, scale ticket, dumpster rental, case study",
      quote_name: nil
    },
    "freight-load-billing" => {
      title: "A Delivered Load That Can't Be Billed",
      description: "How we'd keep a delivered freight load from being billed until each charge has its own document and approval, with the carrier payable kept separate.",
      keywords: "freight billing software, proof of delivery, detention charge, brokerage, case study",
      quote_name: nil
    },
    "option-change-after-orders" => {
      title: "An Option Change After Orders Go Out",
      description: "How we'd revise purchase orders after a homeowner signs an option change, so each trade and accounts payable sees the order that replaced the original.",
      keywords: "production homebuilding software, option change, purchase order revision, case study",
      quote_name: nil
    },
    "hvac-inquiry-ownership" => {
      title: "Who Owns an HVAC Inquiry After Marketing",
      description: "How we'd match a web inquiry to the job booked by phone, so marketing and the branch share one record and a follow-up list does not call a booked visit.",
      keywords: "HVAC software, ServiceTitan, HubSpot, home services lead matching, case study",
      quote_name: nil
    },
    "acquired-brands-job-counts" => {
      title: "When Acquired Brands Count Jobs Differently",
      description: "How we'd build one weekly report on a shared definition of a completed job, traced back to each acquired brand's own data, using sample exports.",
      keywords: "home services rollup, private equity reporting, job completion definition, case study",
      quote_name: nil
    },
    "multi-club-member-activity" => {
      title: "One Member Across Several Clubs",
      description: "How we'd check a member's activity across clubs before anyone sends a win-back message, using sample club records so a visit at one club updates the group view.",
      keywords: "multi-club recreation software, CourtReserve, member activity, win-back, case study",
      quote_name: nil
    }
  }.freeze

  # Quotes keyed by the reviewer's name as stored on /reviews.
  QUOTES = {
    "Nathan" => {
      name: "Nathan",
      role: "Founder, Vestra Software",
      text: "Working with Ahmad has been an incredible experience. They have demonstrated deep technical expertise, clear communication, and a commitment to delivering a high-quality product to our team."
    },
    "Zach Marion" => {
      name: "Zach Marion",
      role: "Founder, Shoreline Waste Solutions",
      text: "A'sTechware have been outstanding partners. They are responsive, detail-oriented, and focused on delivering quality results. I highly recommend them for any project. Looking forward to working with them again in the future."
    },
    "Brianne Harvey" => {
      name: "Brianne Harvey",
      role: "Founder, Restaurant Resource",
      text: "Ahmad has been an exceptional contractor, and we feel incredibly fortunate to have found him. He brings deep technical knowledge to the table, offers thoughtful feedback, and consistently recommends smarter, more efficient solutions."
    },
    "Dale Merritt" => {
      name: "Dale Merritt",
      role: "CEO, Golfpay",
      text: "Been working with Ahmad for almost two years, and he's been great to work with. One of the most reliable developers I've had the pleasure to work with. He's always getting better too."
    },
    "Joseph Chiavatti" => {
      name: "Joseph Chiavatti",
      role: "Technology Founder & REALTOR®",
      text: "Ahmad have helped us with several projects in our company. They are fantastic communicators and do great work. They care about making sure the project is completed the correct way and are quick to communicate on the channels we use."
    }
  }.freeze

  def self.all
    CATALOG
  end

  def self.slugs
    CATALOG.keys
  end

  def self.find(slug)
    CATALOG[slug.to_s]
  end

  def self.quote_for(slug)
    entry = find(slug)
    return nil if entry.blank? || entry[:quote_name].blank?

    QUOTES[entry[:quote_name]]
  end
end
