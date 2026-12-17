# frozen_string_literal: true

# Single source of truth for case study SEO metadata and slugs.
# Used by HomeController#case_study and SitemapController.
class CaseStudyCatalog
  CATALOG = {
    "private-clinic-booking-scribe" => {
      title: "athenahealth Booking & AI Scribe Case Study",
      description: "A'sTechware: How a private clinic books visits and keeps unsigned notes out of the chart until the provider approves the drafted note.",
      keywords: "healthcare AI, medical voice automation, AI medical scribe, athenahealth, private clinic software, case study",
      quote_name: nil
    },
    "serva-legal-process-serving" => {
      title: "Serva Legal Case Study in Process Serving Automation",
      description: "A'sTechware: Serva turns a law firm's email into a signed affidavit and invoice, with GPS proof and reviewed server notes.",
      keywords: "Serva Legal, process serving software, affidavit of service, legal operations automation, process serving SaaS, case study",
      quote_name: nil
    },
    "ai-deal-analyzer" => {
      title: "Real Estate Deal Analysis Software Case Study",
      description: "A'sTechware: From a property address to an offer price an investor can check, with comps, the numbers and the reasoning side by side.",
      keywords: "real estate AI, investment analysis automation, real estate software, property analysis automation, case study",
      quote_name: nil
    },
    "shoreline-waste-logistics" => {
      title: "Can-to-Curb Route Software for Shoreline Waste Solution",
      description: "A'sTechware: Shoreline Waste Solution takes rental cans to the curb and brings them back. A visit photo shows the stop, not that the town emptied the can.",
      keywords: "can-to-curb software, route planning, proof of service, vacation rental trash service, case study",
      quote_name: "Zach Marion"
    },
    "vestra-payments" => {
      title: "Vestra Marketplace Split Payouts Case Study",
      description: "A'sTechware: A $1,000 rent sample divides into $920, $50 and $30. Finance can see that allocation before the payout becomes eligible to send.",
      keywords: "marketplace payments, split payouts, Stripe Connect, payment settlement, fintech engineering, case study",
      quote_name: "Nathan"
    },
    "zofi-cash-fintech" => {
      title: "Payroll Advance Reconciliation Case Study",
      description: "A'sTechware: A payroll deduction points back to the advance that created it. A failed payout or a corrected timesheet stays with the employer.",
      keywords: "earned wage access, payroll settlement automation, fintech software development, case study",
      quote_name: nil
    },
    "golfpay360-tee-time-booking" => {
      title: "Tee-Time Booking & Payments Case Study",
      description: "A'sTechware: Two golfers try for the last player spot in the 7 a.m. group. One booking is confirmed. The other request does not become a second booking.",
      keywords: "golf booking software, tee time booking, Stripe Terminal, POS integration, multi-tenant SaaS, case study",
      quote_name: "Dale Merritt"
    },
    "red-dragon-hvac" => {
      title: "Red Dragon HVAC Job Photo Automation Case Study",
      description: "A'sTechware: A technician texts a job photo from the field. The office gets a draft, and a manager approves it before anything is published.",
      keywords: "HVAC marketing automation, field service software, job photo drafts, manager approval, case study",
      quote_name: nil
    },
    "eventvesta-ai-marketing" => {
      title: "Event Campaign Approval Software Case Study",
      description: "A'sTechware: From one event brief to an approved calendar of posts and ads, drafted, edited and approved before anything runs.",
      keywords: "AI marketing automation, event marketing software, workflow automation, Meta ads automation, case study",
      quote_name: nil
    },
    "instashowing-real-estate" => {
      title: "InstaShowing Real Estate Scheduling Case Study",
      description: "A'sTechware: InstaShowing keeps showing requests and seller approvals together on the listing, so the office can see which request the seller approved.",
      keywords: "real estate software, property showing automation, seller approvals, InstaShowing, case study",
      quote_name: "Joseph Chiavatti"
    },
    "word-of-mouth-modernization" => {
      title: "Word of Mouth Legacy PHP Migration Case Study",
      description: "A'sTechware: How Word of Mouth moved a live marketplace off legacy PHP in stages, with old and new systems running side by side.",
      keywords: "platform modernization, legacy software modernization, marketplace transformation, staged migration, case study",
      quote_name: nil
    },
    "restaurant-resource-rescue" => {
      title: "Restaurant Resource Catalog Search Case Study",
      description: "A'sTechware: Catalog lookup runs on its own index, so a buyer’s search does not wait on the background jobs that refresh supplier stock levels.",
      keywords: "marketplace search, Meilisearch, restaurant equipment parts, inventory search, case study",
      quote_name: "Brianne Harvey"
    },
    "construction-management-platform" => {
      title: "Three Construction Companies and QuickBooks Online",
      description: "A'sTechware: How one contractor keeps three companies' subcontract bills in the right QuickBooks, each company syncing to its own.",
      keywords: "construction software, construction management platform, QuickBooks integration, subcontract automation, case study",
      quote_name: nil
    },
    "atp-pilates-platform" => {
      title: "ATP Pilates Booking & Guided Practice Case Study",
      description: "A'sTechware: How ATP members book a class and keep practicing between visits, with a member app and a studio dashboard staff control.",
      keywords: "ATP, Pilates studio software, fitness booking app, AI instructor, React Native, Next.js, case study",
      quote_name: nil
    },
    "shipper-order-to-pick" => {
      title: "3PL Order Import and Unit Conversion Example",
      description: "A'sTechware: The shipper ordered 10 cases the warehouse would have picked as 10 pieces. The order is held until the case size is confirmed.",
      keywords: "3PL software, warehouse order mapping, EDI 940, fulfillment workflow, case study",
      quote_name: nil
    },
    "medical-records-completeness" => {
      title: "Medical Record Request Tracking for Injury Firms",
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
      title: "Freight Billing and Missing Delivery Receipts",
      description: "A'sTechware: A delivered load that can't be billed yet. The linehaul and the detention charge each need their own documents and approvals.",
      keywords: "freight billing software, proof of delivery, detention charge, brokerage, case study",
      quote_name: nil
    },
    "option-change-after-orders" => {
      title: "Homebuilder Change Orders After Purchasing",
      description: "A'sTechware: The buyer changed the shower after trade orders went out. Each trade's order is revised, and the invoice for the old tub is held.",
      keywords: "production homebuilding software, option change, purchase order revision, case study",
      quote_name: nil
    },
    "hvac-inquiry-ownership" => {
      title: "HVAC Lead Handoff from Website to Dispatch",
      description: "A'sTechware: The homeowner booked by phone. Why is the branch still calling? A web inquiry is linked to the job booked by phone.",
      keywords: "HVAC software, ServiceTitan, HubSpot, home services lead matching, case study",
      quote_name: nil
    },
    "acquired-brands-job-counts" => {
      title: "Combining Job Counts Across Service Companies",
      description: "A'sTechware: One brand closed 106 jobs. Which 100 belong in the group report? Each brand keeps its own count under one shared definition.",
      keywords: "home services rollup, private equity reporting, job completion definition, case study",
      quote_name: nil
    },
    "multi-club-member-activity" => {
      title: "Member Activity Across Multiple Club Locations",
      description: "A'sTechware: Why an active member landed on the win-back list. Activity is checked across clubs before a win-back message goes out.",
      keywords: "multi-club recreation software, CourtReserve, member activity, win-back, case study",
      quote_name: nil
    },
    "subcontractor-bid-leveling" => {
      title: "Subcontractor bid comparison with exclusions",
      description: "A'sTechware: How we'd bring three quotes onto the same scope and keep each original price visible. The lowest total is not ranked until the exclusions are priced.",
      keywords: "subcontractor bid comparison, construction exclusions, bid leveling, case study",
      quote_name: nil
    },
    "drawing-revision-estimate-impact" => {
      title: "Drawing revisions and estimate changes",
      description: "A'sTechware: How we'd trace a revised sheet to the quantities, quotes and estimate lines it could change. The bid stays open until each difference is reviewed.",
      keywords: "drawing revision, construction estimate, addendum, quantity change, case study",
      quote_name: nil
    },
    "jobsite-drawing-revision-check" => {
      title: "Jobsite QR codes and drawing revisions",
      description: "A'sTechware: How a room label could show the approved fixture, the revision a trade saw and what still needs checking before anyone installs the wrong part.",
      keywords: "jobsite QR code, drawing revision, construction field check, case study",
      quote_name: nil
    },
    "construction-estimate-follow-up" => {
      title: "Contractor quote follow-up from email replies",
      description: "A'sTechware: How we'd compare the quote register with the inbox before the owner sends a follow-up. Questions and due calls stay in separate queues.",
      keywords: "contractor quote follow-up, estimate inbox, residential construction, case study",
      quote_name: nil
    },
    "warehouse-unbilled-services" => {
      title: "3PL billing for unbilled warehouse services",
      description: "A'sTechware: How we'd reconcile handling work against the customer's rate card and the draft bill. $1,750 can be drafted today. The last $500 needs a signed request.",
      keywords: "3PL billing, unbilled warehouse services, rate card, case study",
      quote_name: nil
    },
    "warehouse-customer-contribution" => {
      title: "3PL contribution margin by customer",
      description: "A'sTechware: How we'd tie handling time and direct costs to each customer's revenue before a pricing review. The result is contribution, not net profit.",
      keywords: "3PL contribution margin, warehouse costing, customer pricing, case study",
      quote_name: nil
    },
    "rolloff-container-availability" => {
      title: "Roll-off container availability and dispatch",
      description: "A'sTechware: How we'd check the container, return trip and next delivery before dispatch makes a promise. A calendar slot is not a specific box.",
      keywords: "roll-off dispatch, container availability, dumpster scheduling, case study",
      quote_name: nil
    },
    "carrier-invoice-rate-check" => {
      title: "Carrier invoice and rate confirmation audit",
      description: "A'sTechware: How we'd check each extra charge before accounts payable releases a carrier bill. Supported lines stay visible while the open charge holds the invoice.",
      keywords: "carrier invoice audit, rate confirmation, freight accounts payable, case study",
      quote_name: nil
    },
    "orthopedic-referral-to-booking" => {
      title: "Orthopedic referral tracking before booking",
      description: "A'sTechware: How we'd connect each unbooked referral to the person who can move it forward. A complete packet is not an appointment until the visit is booked.",
      keywords: "orthopedic referral tracking, clinic scheduling, unbooked referrals, case study",
      quote_name: nil
    },
    "treatment-plan-follow-up" => {
      title: "Clinic treatment plan follow-up after a visit",
      description: "A'sTechware: How we'd distinguish a scheduled next step, a patient's request to wait and a follow-up the office still owes after the visit ends.",
      keywords: "clinic follow-up, treatment plan, next visit, scheduling handoff, case study",
      quote_name: nil
    },
    "waitlist-cancellation-rebooking" => {
      title: "Clinic waitlist offers and safe rescheduling",
      description: "A'sTechware: How we'd offer an earlier appointment while protecting the booking the patient already has. An expired offer leaves the later visit in place.",
      keywords: "clinic waitlist, cancellation, rescheduling, appointment offer, case study",
      quote_name: nil
    },
    "prior-authorization-status-check" => {
      title: "Prior authorization status by service line",
      description: "A'sTechware: How we'd show the latest payer response, the missing item and the staff member responsible. A mismatched site does not clear the line.",
      keywords: "prior authorization status, specialty clinic, service line, case study",
      quote_name: nil
    },
    "law-firm-inquiry-callbacks" => {
      title: "Law firm intake and missed callbacks",
      description: "A'sTechware: How we'd connect missed calls, messages and web forms to one intake owner and an outstanding promise. An autoresponder does not close the callback.",
      keywords: "law firm intake, missed callbacks, inquiry queue, case study",
      quote_name: nil
    },
    "process-service-stop-instructions" => {
      title: "Process server cancellation acknowledgment",
      description: "A'sTechware: How we'd follow a stop request from the office to a server already on the road. A queued notice is not the same as the server confirming it.",
      keywords: "process serving, cancellation acknowledgment, field dispatch, case study",
      quote_name: nil
    },
    "client-document-checklist" => {
      title: "Law firm client document checklists",
      description: "A'sTechware: How we'd turn a folder of scans into one precise request. Uploaded files and checklist items stay separate, and accepted items are not asked for twice.",
      keywords: "law firm document checklist, client uploads, legal intake, case study",
      quote_name: nil
    },
    "client-matter-status-update" => {
      title: "Reviewed client updates for law firms",
      description: "A'sTechware: How we'd turn a matter timeline into a staff-reviewed client update while keeping internal notes private. The meeting stays unconfirmed.",
      keywords: "law firm client update, matter status, confidential notes, case study",
      quote_name: nil
    },
    "brokerage-inquiry-matching" => {
      title: "Real estate inquiry matching across channels",
      description: "A'sTechware: How we'd keep the Instagram, Zillow and website history while giving one agent the next conversation. A shared phone does not force a merge.",
      keywords: "real estate inquiry matching, brokerage leads, listing inquiries, case study",
      quote_name: nil
    },
    "brokerage-next-call-list" => {
      title: "Real estate CRM callback priorities",
      description: "A'sTechware: How we'd turn callback promises and unanswered requests into a short list each agent can explain. An opt-out removes the call and keeps the owner.",
      keywords: "real estate CRM, callback list, brokerage follow-up, case study",
      quote_name: nil
    },
    "maintenance-invoice-over-approval" => {
      title: "Repair invoice approval for property managers",
      description: "A'sTechware: How we'd compare each vendor charge with the work the owner authorized. A finished repair does not approve the amount above the original estimate.",
      keywords: "property management, repair invoice, owner approval, work order, case study",
      quote_name: nil
    },
    "lease-renewal-follow-through" => {
      title: "Lease renewal tracking from draft to signature",
      description: "A'sTechware: How we'd find a draft stranded between owner approval, delivery and signature. Only an executed agreement counts as a confirmed future term.",
      keywords: "lease renewal tracking, property management, owner approval, signature, case study",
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
      role: "Founder, Shoreline Waste Solution",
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
