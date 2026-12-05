# frozen_string_literal: true

# Single source of truth for case study SEO metadata and slugs.
# Used by HomeController#case_study and SitemapController.
class CaseStudyCatalog
  CATALOG = {
    "private-clinic-booking-scribe" => {
      title: "From Booking to a Provider-Approved Note",
      description: "A'sTechware: How a private clinic books visits and keeps unsigned notes out of the chart until the provider approves the drafted note.",
      keywords: "healthcare AI, medical voice automation, AI medical scribe, athenahealth, private clinic software, case study",
      quote_name: nil
    },
    "serva-legal-process-serving" => {
      title: "Serva Legal Affidavits and Invoices",
      description: "A'sTechware: Serva turns a law firm's email into a signed affidavit and invoice, with GPS proof and reviewed server notes.",
      keywords: "Serva Legal, process serving software, affidavit of service, legal operations automation, process serving SaaS, case study",
      quote_name: nil
    },
    "ai-deal-analyzer" => {
      title: "AI Real Estate Deal Analyzer",
      description: "A'sTechware: From a property address to an offer price an investor can check, with comps, the numbers and the reasoning side by side.",
      keywords: "real estate AI, investment analysis automation, real estate software, property analysis automation, case study",
      quote_name: nil
    },
    "shoreline-waste-logistics" => {
      title: "Route & Proof-of-Service Platform",
      description: "A'sTechware: From a rental checkout to a photo-verified pickup and a monthly bill, with GPS-verified photos and invoices sent monthly.",
      keywords: "logistics automation, trucking dispatch software, route optimization, fleet management, waste logistics, case study",
      quote_name: "Zach Marion"
    },
    "vestra-payments" => {
      title: "Marketplace Split Payments Platform",
      description: "A'sTechware: How one rent payment is split between the owner, reserves and fees as it is paid, with the ledger entries recorded.",
      keywords: "marketplace payments, split payouts, Stripe Connect, payment settlement, fintech engineering, case study",
      quote_name: "Nathan"
    },
    "zofi-cash-fintech" => {
      title: "Earned Wage Access App",
      description: "A'sTechware: From earned wages to an advance payroll can settle, with real-time wage accrual, advances and repayment through payroll deductions.",
      keywords: "earned wage access, payroll settlement automation, fintech software development, case study",
      quote_name: nil
    },
    "golfpay360-tee-time-booking" => {
      title: "Golf Booking & Payments Platform",
      description: "A'sTechware: When two golfers try to book the same 7 a.m. tee time, booking and payment commit one reservation under peak traffic, never two.",
      keywords: "golf booking software, tee time booking, Stripe Terminal, POS integration, multi-tenant SaaS, case study",
      quote_name: "Dale Merritt"
    },
    "red-dragon-hvac" => {
      title: "HVAC Marketing Automation",
      description: "A'sTechware: An HVAC technician's text becomes a manager-approved Google post. A drafted post publishes only after a manager approves it.",
      keywords: "HVAC marketing automation, field service software, local SEO automation, Google Business Profile, case study",
      quote_name: nil
    },
    "eventvesta-ai-marketing" => {
      title: "AI Marketing Workflow Platform",
      description: "A'sTechware: From one event brief to an approved calendar of posts and ads, drafted, edited and approved before anything runs.",
      keywords: "AI marketing automation, event marketing software, workflow automation, Meta ads automation, case study",
      quote_name: nil
    },
    "instashowing-real-estate" => {
      title: "Showings, Offers and Signatures Together",
      description: "A'sTechware: Which offer did the seller see and sign? Showings, offer versions and signatures stay on the listing, and every view is logged.",
      keywords: "real estate software, property showing automation, offer management, InstaShowing, case study",
      quote_name: "Joseph Chiavatti"
    },
    "word-of-mouth-modernization" => {
      title: "Legacy Platform Modernization",
      description: "A'sTechware: How Word of Mouth moved a live marketplace off legacy PHP in stages, with old and new systems running side by side.",
      keywords: "platform modernization, legacy software modernization, marketplace transformation, zero downtime migration, case study",
      quote_name: nil
    },
    "restaurant-resource-rescue" => {
      title: "Hard-to-Find Parts, Made Searchable",
      description: "A'sTechware: How buyers find the right equipment part while supplier stock keeps changing, including part numbers with punctuation and typos.",
      keywords: "marketplace search, Meilisearch, restaurant equipment parts, inventory search, case study",
      quote_name: "Brianne Harvey"
    },
    "construction-management-platform" => {
      title: "From an Estimate Line to a Paid Subcontract",
      description: "A'sTechware: How one contractor keeps three companies' subcontract bills in the right QuickBooks, each company syncing to its own.",
      keywords: "construction software, construction management platform, QuickBooks integration, subcontract automation, case study",
      quote_name: nil
    },
    "atp-pilates-platform" => {
      title: "Studio Booking and Guided Practice",
      description: "A'sTechware: How ATP members book a class and keep practicing between visits, with a member app and a studio dashboard staff control.",
      keywords: "ATP, Pilates studio software, fitness booking app, AI instructor, React Native, Next.js, case study",
      quote_name: nil
    },
    "shipper-order-to-pick" => {
      title: "A Shipper File the Warehouse Can Pick",
      description: "A'sTechware: The shipper ordered 10 cases the warehouse would have picked as 10 pieces. The order is held until the case size is confirmed.",
      keywords: "3PL software, warehouse order mapping, EDI 940, fulfillment workflow, case study",
      quote_name: nil
    },
    "medical-records-completeness" => {
      title: "Medical Records That Arrive Incomplete",
      description: "A'sTechware: Three months of records came back. Why can't the demand go out? Received and complete are tracked as separate states.",
      keywords: "personal injury law software, medical records request, Filevine, legal workflow, case study",
      quote_name: nil
    },
    "rolloff-weight-charge" => {
      title: "Roll-off Swaps and Weight Charges",
      description: "A'sTechware: Where the $48 overweight charge came from. Each tonnage and rental-day charge is tied to its scale ticket and photos.",
      keywords: "roll-off software, waste hauling billing, scale ticket, dumpster rental, case study",
      quote_name: nil
    },
    "freight-load-billing" => {
      title: "A Delivered Load That Can't Be Billed",
      description: "A'sTechware: A delivered load that can't be billed yet. The linehaul and the detention charge each need their own documents and approvals.",
      keywords: "freight billing software, proof of delivery, detention charge, brokerage, case study",
      quote_name: nil
    },
    "option-change-after-orders" => {
      title: "An Option Change After Orders Go Out",
      description: "A'sTechware: The buyer changed the shower after trade orders went out. Each trade's order is revised, and the invoice for the old tub is held.",
      keywords: "production homebuilding software, option change, purchase order revision, case study",
      quote_name: nil
    },
    "hvac-inquiry-ownership" => {
      title: "Who Owns an HVAC Inquiry After Marketing",
      description: "A'sTechware: The homeowner booked by phone. Why is the branch still calling? A web inquiry is linked to the job booked by phone.",
      keywords: "HVAC software, ServiceTitan, HubSpot, home services lead matching, case study",
      quote_name: nil
    },
    "acquired-brands-job-counts" => {
      title: "When Acquired Brands Count Jobs Differently",
      description: "A'sTechware: One brand closed 106 jobs. Which 100 belong in the group report? Each brand keeps its own count under one shared definition.",
      keywords: "home services rollup, private equity reporting, job completion definition, case study",
      quote_name: nil
    },
    "multi-club-member-activity" => {
      title: "One Member Across Several Clubs",
      description: "A'sTechware: Why an active member landed on the win-back list. Activity is checked across clubs before a win-back message goes out.",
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
