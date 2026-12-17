# frozen_string_literal: true

# SEO integration landing pages: slugs, copy, and links to case studies / industries.
class IntegrationCatalog
  INTEGRATIONS = {
    "quickbooks-online" => {
      name: "QuickBooks Online",
      title: "QuickBooks Online integration for job costs and approvals",
      seo_title: "QuickBooks Online Integration Services",
      meta_description: "Connect approved bills and job costs to the correct QuickBooks Online company. See how a contractor handles three separate sets of books.",
      proof_label: "Check the company before posting",
      proof_blog: "multi-company-construction-software-quickbooks",
      proof_fallback: "/case-studies/construction-management-platform",
      intro: [
        "The total can be right while the company is wrong. Before posting a bill, the connection needs to match the company, vendor, job and cost code. An uncertain match should go back to a reviewer.",
        "Sample decision: Company B is active, but Company A signed the subcontract. Show the mismatch before anything is sent. After the correction, confirm the company and posting reference. Sample names only.",
        "On a Las Vegas general contractor platform we shipped, three legally separate companies share one login with per-company QuickBooks accounts. Review a contractor invoice workflow on the construction page, explore subcontractor invoice automation, or send a general integration enquiry."
      ],
      related_links: [
        { label: "Review a contractor invoice workflow", path: "/solutions/construction#invoice-review" },
        { label: "See the subcontractor invoice checks", path: "/solutions/construction/subcontractor-invoice-automation" }
      ],
      operations: {
        heading: "Jobs, bills, and payments",
        table: {
          headers: ["Record", "Direction", "Approval owner", "Retry"],
          rows: [
            ["Job / estimate", "Ops → QuickBooks", "Estimator confirms company and cost codes", "Lookup by QuickBooks ID before create"],
            ["Vendor bill", "Ops → QuickBooks", "Controller clears unmatched vendor or amount", "Held row retries after mapping"],
            ["Payment", "QuickBooks → Ops", "Bookkeeper confirms paid status on the job", "Webhook replay is idempotent"]
          ]
        },
        paragraphs: [
          "API adapters, OAuth, and Change Data Capture sit behind these checks. They do not replace company selection or the duplicate check."
        ]
      },
      use_cases: [
        "Multi-company construction platforms that need independent QuickBooks ledgers behind one application login",
        "Job costing when cost codes must be picked from a shared master list mirrored from QuickBooks Online",
        "Pushing estimates, subcontracts, vendor invoices, and subcontractor payments without duplicate numbering in QuickBooks",
        "Starting sequences from existing QuickBooks numbering so cutover does not collide with live books",
        "Contractor platforms replacing PDF templates and manual re-entry between the field and accounting"
      ],
      what_we_build: [
        "OAuth-connected QuickBooks Online adapters with per-company credential isolation",
        "Two-way sync for jobs, items/cost codes, invoices, and payments with ID-level matching",
        "Change Data Capture mirroring of QuickBooks Item lists with human mapping for exceptions",
        "Per-company atomic NumberSequence tables aligned with QuickBooks-bound external IDs",
        "Decimal-safe money fields end to end so synced totals match QuickBooks rounding rules",
        "Monitoring, retry queues, and operator dashboards when sync rows need manual resolution"
      ],
      case_study_slugs: %w[construction-management-platform],
      industry_path: :industry_construction_path,
      industry_label: "Construction software",
      faqs: [
        {
          q: "Can one platform sync multiple QuickBooks Online companies?",
          a: "Yes. On the construction platform we shipped, three companies toggle in the application header, each with its own QuickBooks connection, numbering sequences, and ledger isolation."
        },
        {
          q: "How do you prevent duplicate invoice or job numbers in QuickBooks?",
          a: "We assign numbers inside database transactions with per-company counters, store QuickBooks internal IDs on every pushed record, and bind platform IDs so sync cannot create duplicates."
        },
        {
          q: "Which side owns the cost code list?",
          a: "QuickBooks Online is authoritative. The platform mirrors QuickBooks Items via CDC, enforces pick-only inputs in the UI, and flags unmatched rows for mapping instead of silently creating duplicates."
        },
        {
          q: "Do you support QuickBooks Desktop?",
          a: "We have shipped QuickBooks Online and QuickBooks Desktop. Desktop uses a different connector and conflict model than Online. We scope which edition you need in discovery."
        },
        {
          q: "How long does a QuickBooks integration take?",
          a: "A focused QuickBooks slice on an existing platform often fits a 4–6 week milestone with discovery, entity mapping, error handling, and reconciliation tooling. Multi-company cutovers add mapping time up front."
        }
      ]
    },
    "stripe" => {
      name: "Stripe & Stripe Connect",
      title: "Stripe & Stripe Connect Integration",
      seo_title: "Stripe Connect Integration for Marketplace Payouts",
      meta_description: "A'sTechware builds Stripe and Stripe Connect for marketplaces: split payouts, Stripe Terminal, idempotent webhooks and ledger-first reconciliation.",
      proof_label: "Follow a marketplace payout through Vestra",
      proof_path: "/case-studies/vestra-payments",
      intro: [
        "Choose the path you need: platform payouts with Connect splits, a single merchant checkout, or a provider switch.",
        "Sample allocation for platform payouts: $2,400 collected → $2,080 owner, $200 reserve, $120 platform fee. The three parts sum to the gross before payout.",
        "A repeated payment notice with the same idempotency key updates the ledger once. We have shipped Connect splits on a PropTech marketplace and Stripe Terminal on a golf booking platform."
      ],
      operations: {
        heading: "Three Stripe choices",
        table: {
          headers: ["Path", "When it fits", "What you verify"],
          rows: [
            ["Platform payouts (Connect)", "One charge must fund several parties", "Split rules and who can release a held payout"],
            ["Single merchant checkout", "You are the merchant of record", "PaymentIntent success and refund ownership"],
            ["Provider switch", "Fees or features force a cutover", "Open authorizations—plan the switch separately"]
          ]
        },
        paragraphs: [
          "Plan a provider switch on the payment migration page when fees or features force a cutover."
        ]
      },
      use_cases: [
        "Marketplace rent or service payments that split across owners, reserves, and platform fees at charge time",
        "Stripe Connect Custom or Express onboarding with KYC/KYB signals from Plaid or similar providers",
        "Card-present Stripe Terminal on booking or field-service flows alongside online charges",
        "Webhook-driven payout state machines with dead-letter handling when providers retry events",
        "Booking or logistics platforms that need Stripe alongside operational triggers (confirmations, invoices)"
      ],
      what_we_build: [
        "Double-entry ledger modules that record charges before bank movements",
        "Split rule engines versioned per transaction type with audit-friendly logs",
        "Stripe Connect account onboarding, capability checks, and payout scheduling",
        "Stripe Terminal and PaymentIntent flows with idempotent capture paths",
        "Webhook ingestion with signature verification, replay protection, and idempotency stores",
        "Operator tooling for stuck payouts, dispute trails, and safe test environments"
      ],
      case_study_slugs: %w[vestra-payments golfpay360-tee-time-booking shoreline-waste-logistics],
      industry_path: :industry_financial_path,
      industry_label: "Fintech & payments",
      faqs: [
        {
          q: "Do you implement Stripe Connect Standard, Express, or Custom?",
          a: "We have shipped Stripe Connect Custom/Express patterns on marketplace platforms. The right account type depends on who owns onboarding UX and liability. We map that in discovery."
        },
        {
          q: "How do you prevent duplicate charges or split errors?",
          a: "Every charge, split, and payout carries an idempotency key. Webhooks update state machines; exhausted retries land in queues your team can replay safely."
        },
        {
          q: "Have you integrated Stripe Terminal?",
          a: "Yes on GolfPay360: card-present Stripe Terminal alongside Clover and Square POS SDKs on a high-concurrency booking platform."
        },
        {
          q: "Can Stripe trigger downstream ops workflows?",
          a: "On Shoreline Waste Solution, a completed curb visit and the customer’s invoice stay on the same property record. The photo records the visit, not the town’s collection."
        },
        {
          q: "Are you a PCI-certified processor?",
          a: "We design flows to support PCI DSS expectations and tokenize card data through Stripe. We do not claim PCI certification on your behalf."
        }
      ]
    },
    "payment-gateway-migration" => {
      name: "Payment Processor Migration",
      title: "Payment Processor Migration",
      seo_title: "Payment Gateway Migration Services",
      meta_description: "A'sTechware plans payment processor migrations for booking and SaaS platforms: online and card-present cutover, webhooks and reconciliation.",
      proof_label: "See how ongoing payment records are reconciled",
      proof_path: "/integrations/stripe",
      intro: [
        "Cutover checklist for switch day: in-flight authorizations (processor dashboard + finance lead), open refunds (support + bookkeeper), and disputes (ops + counsel). Each item names the system of record and the person who can pause.",
        "Sample go-or-pause: if settlement totals from the old processor and the new ledger disagree by more than the agreed threshold, pause new charges and finish in-flight refunds on the old rail.",
        "GolfPay360 supported multiple payment processors. For a provider switch, first list open authorizations, refunds and unsettled transactions."
      ],
      operations: {
        heading: "Overlap responsibilities",
        table: {
          headers: ["Item", "System during overlap", "Person"],
          rows: [
            ["In-flight payments", "Old processor until capture completes", "Finance lead"],
            ["Refunds", "Processor that took the original charge", "Support lead"],
            ["Disputes", "Processor case tools + your ledger", "Ops + counsel"]
          ]
        },
        paragraphs: [
          "Explore Stripe Connect payouts when the work is an ongoing Stripe connection rather than a cutover."
        ]
      },
      use_cases: [
        "Booking or SaaS platforms adding Stripe Terminal or a new processor alongside legacy POS SDKs",
        "Cutting card-present and online flows over without double bookings or double charges during peak events",
        "Replaying webhook history to rebuild ledger balances before decommissioning an old processor",
        "Mapping saved customer payment methods and merchant accounts per tenant on multi-tenant products",
        "Fintech or marketplace products that must keep split-payout rules stable while changing processors"
      ],
      what_we_build: [
        "Migration runbooks with parallel-run or phased cutover options and rollback gates",
        "Ledger backfills that reconcile legacy processor exports against in-app balances",
        "Idempotent charge and refund adapters shared across old and new rails during transition",
        "Webhook consolidation layers that normalize events into one internal money model",
        "POS and Terminal integration testing under concurrency and offline retries",
        "Monitoring and alerting for divergence between processor dashboards and your database ledger"
      ],
      case_study_slugs: %w[golfpay360-tee-time-booking],
      industry_path: :industry_financial_path,
      industry_label: "Fintech & payments",
      faqs: [
        {
          q: "Have you migrated production traffic between payment processors?",
          a: "Yes. We have shipped Stripe Terminal, Clover, and Square on GolfPay360 and run processor migrations with parallel-run plans when cutting over production traffic."
        },
        {
          q: "How do you avoid double charges during cutover?",
          a: "Distributed locks, idempotent PaymentIntent or charge IDs, and feature flags that route new checkouts to one processor at a time while in-flight authorizations expire cleanly."
        },
        {
          q: "Can you migrate card-present and online together?",
          a: "Yes when the architecture shares one ledger. We sequence Terminal/POS cutovers separately from e-commerce if hardware certification timelines differ."
        },
        {
          q: "What data do you need from the old processor?",
          a: "Settlement files, charge IDs, refund history, and customer token maps. We inventory gaps in discovery before promising a timeline."
        }
      ]
    },
    "twilio" => {
      name: "Twilio",
      title: "Twilio SMS, Voice & AI Phone Agents",
      seo_title: "Twilio Integration for Calls, Texts & Booking",
      meta_description: "A'sTechware builds Twilio SMS, voice and phone-agent integration for clinics and home services, wired into the workflows your team already runs.",
      proof_label: "Follow a technician’s photo to a manager’s draft",
      proof_path: "/case-studies/red-dragon-hvac",
      intro: [
        "Missed call, booking confirmation, and field photo each land in a different inbox or record. A failed delivery alerts staff; a later reply follows the current booking owner if the appointment already changed."
      ],
      operations: {
        heading: "Where each reply goes",
        table: {
          headers: ["Event", "Receives the reply", "If delivery fails"],
          rows: [
            ["Missed call", "Front-desk callback queue", "Staff see an undelivered flag and call back manually"],
            ["Booking confirmation", "Patient or customer record + SMS thread", "Office resends or phones; status stays unconfirmed"],
            ["Field photo (MMS)", "Manager draft queue for that job", "Photo stays on the phone until retry succeeds"]
          ]
        },
        paragraphs: [
          "If the booking already moved to another slot before a late reply arrives, the reply attaches to the updated booking owner—not the cancelled slot."
        ]
      },
      use_cases: [
        "After-hours and overflow voice booking for clinics with transcripts routed to staff queues",
        "MMS-to-workflow ingestion so field staff text photos without installing another app",
        "SMS confirmations and alerts tied to showing requests, dispatch events, or booking commits",
        "AI phone agents with latency-optimized paths and human escalation when confidence drops",
        "Two-way SMS threads logged against job, listing, or patient records for auditability"
      ],
      what_we_build: [
        "Twilio Voice call flows with recording policies aligned to your compliance posture",
        "Programmable Messaging webhooks with signature validation and idempotent handlers",
        "MMS media download pipelines with metadata stripping and secure storage",
        "Bridging telephony events to booking, dispatch, or marketing approval dashboards",
        "Queue and staff notification wiring when calls arrive outside business hours",
        "Observability on delivery failures, latency, and carrier error codes"
      ],
      case_study_slugs: %w[private-clinic-booking-scribe red-dragon-hvac instashowing-real-estate],
      industry_path: :industry_private_clinics_path,
      industry_label: "Private clinics",
      faqs: [
        {
          q: "Have you built HIPAA-ready Twilio voice flows?",
          a: "Yes. On our private clinic project we use Twilio telephony on BAA-covered infrastructure with PHI de-identification before LLM calls and no long-term audio retention on the scribe path."
        },
        {
          q: "Can technicians use SMS only?",
          a: "On Red Dragon HVAC, technicians text MMS photos; Twilio ingests media, strips metadata, and routes captions through an approval dashboard before Google or Meta publishing."
        },
        {
          q: "Do you build conversational IVR or AI agents on Twilio?",
          a: "We ship natural-language voice agents when latency and compliance constraints are designed first, with deterministic fallbacks when models or carriers fail."
        },
        {
          q: "Which regions do you support?",
          a: "We deploy for teams in the United States, United Kingdom, Canada, and Australia, selecting Twilio numbers and routing based on your compliance and data residency needs."
        },
        {
          q: "Can Twilio trigger billing or ops events?",
          a: "On InstaShowing, Twilio SMS alerts participate in the showing workflow. Similar patterns apply when SMS must confirm appointments or dispatch updates."
        }
      ]
    },
    "microsoft-365-outlook" => {
      name: "Microsoft 365 & Outlook",
      title: "Microsoft 365 & Outlook Email Automation",
      seo_title: "Outlook Email Automation for Bills & Documents",
      meta_description: "A'sTechware builds Microsoft 365 and Outlook automation for construction: vendor bills from shared mailboxes matched to subcontracts and jobs.",
      proof_label: "Connect job costs and bills to QuickBooks Online",
      proof_path: "/integrations/quickbooks-online",
      intro: [
        "Sample: a subcontractor PDF arrives in the shared mailbox. The draft extracts $18,400 and cannot match a job, so it stays unmatched. A forwarded duplicate of the same PDF is recognized and does not create a second draft.",
        "The original email and attachment stay beside the draft. The controller approves a post to the job and to QuickBooks. Mailbox intake is separate from accounting sync."
      ],
      operations: {
        heading: "Empty mapping sheet (takeaway)",
        table: {
          headers: ["Mailbox field", "Job / subcontract field", "Owner"],
          rows: [
            ["Vendor name on PDF", "Vendor record", "AP lead"],
            ["Amount", "Bill draft amount", "Controller"],
            ["Job or PO reference", "Open subcontract", "PM"],
            ["Attachment hash", "Duplicate check", "System + AP"]
          ]
        },
        paragraphs: [
          "Copy this sheet for your first discovery call. Fill it before promising automatic posts."
        ]
      },
      use_cases: [
        "Shared mailbox ingestion that attaches vendor bills to the correct job and subcontract",
        "Parsing subcontractor replies and insurance certificates into structured job records",
        "Routing estimate and contract PDFs generated in-app back through Outlook threads stakeholders already watch",
        "Multi-company construction groups where each entity has different branding but shared estimating staff",
        "Reducing retyping between Outlook, estimating tools, and accounting systems"
      ],
      what_we_build: [
        "Microsoft Graph / Outlook integrations with least-privilege OAuth scopes",
        "Mailbox listeners that classify attachments and match them to open subcontracts",
        "Human review queues when parser confidence is low or multiple jobs match",
        "Ties between email-derived bills and payment guards (signed contract, current insurance)",
        "Audit logs on every automated mailbox action and manual override",
        "Retry and dead-letter handling when Graph throttles or messages arrive out of order"
      ],
      case_study_slugs: %w[construction-management-platform],
      industry_path: :industry_construction_path,
      industry_label: "Construction software",
      faqs: [
        {
          q: "Do you read shared mailboxes or individual inboxes?",
          a: "On the construction platform, vendor billing centers on shared mailboxes tied to job records. We scope mailbox types and consent models in discovery."
        },
        {
          q: "How do you match an email to the right subcontract?",
          a: "We combine vendor identifiers, job numbers, and attachment fingerprints. Ambiguous matches surface in a review UI instead of posting silently to the wrong job."
        },
        {
          q: "Does this replace QuickBooks?",
          a: "No. Outlook automation feeds operational records; QuickBooks Online remains the accounting system of record with synced invoices and payments."
        },
        {
          q: "What about Microsoft 365 security requirements?",
          a: "We use tenant-scoped OAuth, store refresh tokens securely, and document scopes for your IT review. Typical Microsoft 365 setups use an admin consent flow so your tenant admin approves the app once."
        }
      ]
    },
    "google-business-profile" => {
      name: "Google Business Profile",
      title: "Google Business Profile Automation",
      seo_title: "Google Business Profile Posting Automation",
      meta_description: "A'sTechware builds Google Business Profile integration for home services: job photos become local posts only after a manager approves them.",
      proof_label: "Follow a technician’s photo to a manager’s draft",
      proof_path: "/case-studies/red-dragon-hvac",
      intro: [
        "Photo → location check → draft caption → manager decision. Map ranking is not promised here; the verified example is approved posting from job photos.",
        "Rejected image example: a draft that shows a house number is held back. The manager crops or rejects it, then approves a corrected version. Staff see draft, approved, and live states per branch."
      ],
      operations: {
        heading: "Branch, consent, and live confirmation",
        paragraphs: [
          "Branch selection picks which Google location receives the post. Consent covers customer-facing photos without plates, faces, or addresses. When Google accepts the post, the dashboard shows live; when it rejects media, the manager sees the error and can retry."
        ]
      },
      use_cases: [
        "Daily photo-verified Google posts from field crews without asking them to write copy",
        "Approval dashboards that block publishing until managers review Vision-generated captions",
        "Stripping sensitive EXIF metadata while keeping city or neighborhood context for local SEO",
        "Publishing the same approved asset to Google Business Profile and Meta with one workflow",
        "Equipment-aware captions (for example furnace or AC model names) that stay technically credible"
      ],
      what_we_build: [
        "Google Business Profile API publishing with OAuth and location scoping",
        "Event-driven MMS ingestion via Twilio with secure media fetch and storage",
        "Vision AI captioning with guardrails and human kill-switches",
        "GPS or job-context enrichment for localized keywords without fabricating addresses",
        "Dashboards showing draft, approved, and live post states per technician",
        "Failure alerts when Google or Meta APIs reject media or rate-limit publishing"
      ],
      case_study_slugs: %w[red-dragon-hvac],
      industry_path: :industry_home_services_path,
      industry_label: "HVAC & home services",
      faqs: [
        {
          q: "Do technicians need a mobile app?",
          a: "No on Red Dragon HVAC. They text MMS photos. The pipeline handles ingestion, enrichment, and publishing after manager approval."
        },
        {
          q: "Can you publish to Facebook or Instagram too?",
          a: "Yes. The same case study integrates Meta Graph API with the same approval gate before anything goes live."
        },
        {
          q: "How do you keep captions from sounding like spam?",
          a: "Vision AI drafts natural language; managers edit or reject. Equipment labels come from recognized objects, not generic SEO templates."
        },
        {
          q: "What access do you need to Google Business Profile?",
          a: "OAuth to the locations you authorize. We document required roles for your marketing lead and IT admin during setup."
        }
      ]
    },
    "docusign" => {
      name: "DocuSign",
      title: "DocuSign Integration",
      seo_title: "DocuSign Integration for Approval Workflows",
      meta_description: "A'sTechware builds DocuSign integration for legal and real estate: signing order, offer packages, and an audit trail on every document view.",
      proof_label: "Follow one instruction through Serva Legal",
      proof_path: "/case-studies/serva-legal-process-serving",
      intro: [
        "Sample agreement: two signers, one correction to a date field before anyone signs, then a final signed copy. Changing a signed party or the dollar amount after send needs a new signature request; a typo fix before the first signature can stay on the same envelope when DocuSign allows correction.",
        "Serva Legal used a built-in signing tool (server then commissioner), not a DocuSign deployment. That project is a related workflow example here, not proof of DocuSign in production."
      ],
      operations: {
        heading: "When a new signature request is required",
        table: {
          headers: ["Change", "Same envelope?", "Owner"],
          rows: [
            ["Typo before first signature", "Often yes, if the provider allows correct", "Sender"],
            ["New signer or amount after send", "No—new request", "Sender + counsel"],
            ["Void after partial sign", "Void then new request", "Ops"]
          ]
        }
      },
      use_cases: [
        "Process serving affidavits with ordered signers and immutable audit logs",
        "Real estate offer packages with encrypted attachments and view tracking",
        "Subcontract execution gates that block payments until DocuSign shows EXECUTED status",
        "Multi-tenant SaaS where each customer brings their own DocuSign account or shares a platform envelope",
        "Webhook-driven status updates that reconcile partial signings and voided envelopes"
      ],
      what_we_build: [
        "DocuSign envelope builders populated from your case, listing, or job records",
        "Signing order enforcement and recipient role mapping",
        "Webhook handlers that update internal state machines idempotently",
        "Storage of completed PDFs with tamper-evident hashes linked to source records",
        "Staff UI for resend, void, and correct recipient mistakes without breaking audit trails",
        "Sandbox-to-production promotion checklists and embedded signing where appropriate"
      ],
      case_study_slugs: %w[serva-legal-process-serving instashowing-real-estate],
      industry_path: :industry_legal_path,
      industry_label: "Legal operations",
      faqs: [
        {
          q: "Have you wired DocuSign into court or compliance workflows?",
          a: "We integrate DocuSign for approval workflows where envelopes must match your records. Serva Legal’s affidavits used a built-in signing tool (not DocuSign); that project is a related signing workflow, not a DocuSign deployment."
        },
        {
          q: "Can DocuSign gate payments or job status?",
          a: "On the construction platform, payments require EXECUTED subcontract status. DocuSign patterns are similar wherever signature state must block money movement."
        },
        {
          q: "Do you support embedded signing?",
          a: "Yes. We choose embedded vs email invite per UX and compliance needs, and have shipped both patterns."
        },
        {
          q: "How do you handle webhook retries?",
          a: "Signature verification, idempotent status transitions, and logs so duplicate Completed events cannot double-advance a record."
        }
      ]
    },
    "fhir-ehr" => {
      name: "FHIR & EHR",
      title: "EHR integration with FHIR and athenahealth",
      seo_title: "FHIR & EHR Integration Services",
      meta_description: "See how an athenahealth integration handles appointments and signed visit notes. Check the permissions needed for your EHR before development.",
      proof_label: "See the provider review",
      proof_path: "/case-studies/private-clinic-booking-scribe#synthetic-views",
      intro: [
        "Reading an appointment and writing a signed note need different permissions. We check each operation against the EHR and the account your team will use.",
        "In the private clinic project, scheduling changes and provider-approved notes reached athenahealth through separate steps. For another EHR, which record can the application read, which changes can it send and how will the office see a rejected update? Additional vendors stay conditional on access. Use a normal contact enquiry for an integration project."
      ],
      operations: {
        heading: "Plain-language record map for administrators",
        table: {
          headers: ["Record", "Source", "Destination", "Conflict owner"],
          rows: [
            ["Appointment slot", "Clinic app or athenahealth", "The other system", "Front-desk lead reviews same-slot conflicts"],
            ["Draft visit note", "Scribe in clinic app", "Chart only after sign-off", "Provider"],
            ["Patient identifiers", "EHR", "Stay out of model prompts", "Compliance lead"]
          ]
        },
        paragraphs: [
          "FHIR R4, SMART authorization, and failure recovery (queues, cached reads where safe, explicit fallback) sit in the technical list below. One scheduling conflict names the front-desk lead as review owner before a second write."
        ]
      },
      use_cases: [
        "Bi-directional appointment and availability sync between a patient-facing app and athenahealth",
        "Pushing provider-approved SOAP notes to the EHR after AI-assisted drafting",
        "Adapter layers that add Epic, Cerner, or eClinicalWorks without rewriting the patient app",
        "Conflict detection when the EHR and your platform both edit the same slot or document",
        "Audit trails on every FHIR read and write for compliance reviews"
      ],
      what_we_build: [
        "SMART on FHIR OAuth flows with token refresh and scoped least privilege",
        "FHIR R4 resource mappers for appointments, patients, practitioners, and clinical notes",
        "Reconciliation jobs that detect drift between your cache and the EHR",
        "Provider approval queues before outbound clinical documents post",
        "PHI boundaries so de-identified AI layers never receive raw identifiers",
        "Monitoring on throttling, partial batches, and failed writes with replay tooling"
      ],
      case_study_slugs: %w[private-clinic-booking-scribe],
      industry_path: :industry_healthcare_path,
      industry_label: "Healthcare AI",
      faqs: [
        {
          q: "Which EHR have you integrated in production?",
          a: "athenahealth FHIR R4 bi-directionally on our private clinic project. Additional FHIR-capable EHRs are adapter implementations on the same integration layer, not greenfield rebuilds."
        },
        {
          q: "Is the integration HIPAA compliant?",
          a: "We build HIPAA-ready systems with BAAs, access controls, and audit logging appropriate to your role. We do not claim HIPAA compliance on your behalf without your policies and vendor chain in place."
        },
        {
          q: "Can AI write directly into the chart?",
          a: "No on the shipped platform. Providers approve SOAP notes before FHIR writes. The LLM never sees patient identifiers in prompts."
        },
        {
          q: "Do you support HL7 v2 as well as FHIR?",
          a: "Yes. Our primary documented production path is FHIR R4 with athenahealth; we have also shipped HL7 v2 interfaces when hospitals require them."
        },
        {
          q: "How do you handle EHR downtime?",
          a: "Queues, cached reads where safe, and explicit failure surfaces so front desk staff know when booking must fall back to manual EHR entry."
        }
      ]
    },
    "reso-mls" => {
      name: "MLS & RESO",
      title: "MLS & RESO Web API Integration",
      seo_title: "MLS & RESO Web API Integration Services",
      meta_description: "A'sTechware builds MLS and RESO Web API integration so listing data reaches showing and offer workflows without retyping fields from the MLS.",
      proof_label: "See how a seller approves a showing",
      proof_path: "/case-studies/instashowing-real-estate",
      intro: [
        "Listing becomes unavailable while a viewing request is open: the MLS status-change timestamp wins. Agents see the listing as unavailable; new showings pause; an open request waits for the listing agent to cancel or rebook. Verified coverage is the InstaShowing RESO path; other boards need access questions answered before scoping."
      ],
      operations: {
        heading: "Access questions before scoping a market",
        table: {
          headers: ["Question", "Why it matters"],
          rows: [
            ["Which board and contract grant RESO or API access?", "Keys and field maps differ by board"],
            ["Who owns the showing when status flips?", "Pause rules need a named agent"],
            ["How fresh must listing status be?", "TTL and change hooks set buyer expectations"]
          ]
        },
        paragraphs: [
          "Future connections stay labeled as adapters until that board’s access is confirmed. Verified coverage is not the same as every MLS."
        ]
      },
      use_cases: [
        "Pulling live listing fields into showing request and approval workflows",
        "Keeping agent-facing availability in sync with MLS status changes",
        "Feeding offer documents with listing identifiers and parties without manual re-entry",
        "Board-specific RESO quirks isolated in adapters so the app layer stays stable",
        "Combining MLS data with calendar sync across Google, Outlook, and iCloud"
      ],
      what_we_build: [
        "RESO Web API clients with OAuth and board-specific field mapping",
        "Normalized listing caches with TTL and change detection",
        "Hooks from listing updates into showing rules and marketing assets",
        "Audit logs when agents view or export offer attachments",
        "Fallback handling when boards throttle or partial feeds fail overnight",
        "Test fixtures from sandbox MLS datasets before production keys"
      ],
      case_study_slugs: %w[instashowing-real-estate],
      industry_path: :industry_real_estate_path,
      industry_label: "Real estate software",
      faqs: [
        {
          q: "Have you integrated RESO Web API in production?",
          a: "Yes on InstaShowing for MLS listing data alongside showing scheduling and seller approvals."
        },
        {
          q: "Can you support non-RESO MLS feeds?",
          a: "When a board exposes a documented API or RETS/RESO variant, we implement an adapter. Feasibility depends on the board's contractual and technical access, confirmed in discovery."
        },
        {
          q: "How do you keep MLS data fresh?",
          a: "Scheduled sync plus change hooks where the board supports them, with visible timestamps so agents know when a listing last updated."
        },
        {
          q: "Does MLS integration include CRM features?",
          a: "Our shipped MLS-backed scope is operational: showings, feedback, and offers. CRM-style nurture flows are a separate scope when you need them."
        }
      ]
    }
  }.freeze

  INDEX_META_DESCRIPTION = "A'sTechware ships integrations in production: QuickBooks, Stripe, Twilio, Outlook, DocuSign, FHIR and MLS for US, UK, Canadian and Australian teams.".freeze

  def self.all
    INTEGRATIONS
  end

  def self.slugs
    INTEGRATIONS.keys
  end

  def self.find(slug)
    INTEGRATIONS[slug.to_s]
  end

  def self.ordered
    INTEGRATIONS.sort_by { |_slug, entry| entry[:name].to_s.downcase }
  end
end