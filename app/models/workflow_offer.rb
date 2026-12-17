# frozen_string_literal: true

# Server-side catalogue for a workflow review. The posted key is accepted
# only when it matches one of these records.
class WorkflowOffer
  KEY = /\A[a-z]{1,20}\z/

  # One shared customer promise across home, sector pages, contact and confirmation.
  CUSTOMER_PROMISE = "Bring one task that slows your team down. In a free 30-minute call, we’ll walk through it with you. Afterward, you’ll receive a short written assessment of the problem and one practical change to try.".freeze

  CONFIRMATION = "We received your request. We’ll follow up to arrange your free consultation. After the call, we’ll send you a short written assessment.".freeze

  Offer = Struct.new(
    :key, :section_id, :name, :heading, :body, :takeaway,
    :proof_label, :proof_path, :request_label, :message_prompt,
    :example, :worksheet_title, :homepage_path, :guides, :aside,
    keyword_init: true
  )

  ALL = {
    "construction" => Offer.new(
      key: "construction",
      section_id: "invoice-review",
      name: "Free invoice workflow review",
      heading: "Would this bill put you over the approved subcontract?",
      body: "Tell us how a subcontractor bill moves from your inbox to QuickBooks. We’ll identify where to check approved changes, the remaining balance and the company that should receive the bill.",
      takeaway: "A simple check your team can try before the next bill is approved.",
      proof_label: "See how a contractor keeps three sets of books separate",
      proof_path: "/case-studies/construction-management-platform",
      request_label: "Request my free invoice workflow review",
      message_prompt: "Which step takes the most time when a bill arrives?",
      example: "Start with a $100,000 subcontract, $5,000 in approved changes and $94,000 already billed. The balance is $11,000. A $12,500 request is $1,500 over. An $11,000 request has no excess. The comparison prompts a review. It does not approve payment. This simplified example excludes tax, retainage and credits.",
      worksheet_title: "Bill review worksheet",
      homepage_path: "/solutions/construction#invoice-review",
      guides: [
        ["subcontractor-invoice-checks-before-quickbooks", "Check a bill against the remaining subcontract balance"],
        ["scanned-construction-plans-estimate-review", "See how to check a scanned takeoff"]
      ],
      aside: "#{CUSTOMER_PROMISE} Looking at estimating instead? Use Discuss a project."
    ),
    "healthcare" => Offer.new(
      key: "healthcare",
      section_id: "clinic-review",
      name: "Free clinic workflow review",
      heading: "What happens after someone books by phone?",
      body: "Choose one booking or follow-up that staff enter twice. We’ll trace what the caller hears, what the front desk sees and how staff verify the appointment reached the schedule.",
      takeaway: "A confirmation step and a plan for who checks uncertain bookings.",
      proof_label: "Follow a booking and a provider-approved note",
      proof_path: "/case-studies/private-clinic-booking-scribe",
      request_label: "Request my free clinic workflow review",
      message_prompt: "Where does your team check the final booking? Please leave out patient information.",
      example: "A caller requests Friday at 11. The scheduling system has yet to confirm it. The front desk needs to see a pending request and check the schedule before anyone tries again.",
      worksheet_title: "Five questions for a booking demo",
      homepage_path: "/solutions/private-clinics#clinic-review",
      guides: [
        ["ai-receptionist-for-clinics", "Try five questions for a booking demo"],
        ["athenahealth-booking-sync-conflicts", "Check what happens when two patients want one slot"]
      ],
      aside: "#{CUSTOMER_PROMISE} For a larger clinic system, use Discuss a project."
    ),
    "logistics" => Offer.new(
      key: "logistics",
      section_id: "dispatch-review",
      name: "Free dispatch review",
      heading: "Who updates the driver when tomorrow’s route changes?",
      body: "Pick a changed booking, missed stop or disputed visit. We’ll follow the update from the dispatcher to the driver and back to the office.",
      takeaway: "A checklist for who changes the route, who confirms it and who resolves a missed stop.",
      proof_label: "See how Shoreline verifies curb visits",
      proof_path: "/case-studies/shoreline-waste-logistics",
      request_label: "Request my free dispatch review",
      message_prompt: "Which change is hardest for dispatch to get to a driver?",
      example: "A guest moves checkout from Tuesday to Thursday. Dispatch moves the departure check, keeps the agreed collection-day tasks and asks the driver to confirm the new route.",
      worksheet_title: "Route-change worksheet",
      homepage_path: "/solutions/logistics#dispatch-review",
      guides: [
        ["vacation-rental-trash-service-calendar", "Work through a changed rental checkout"],
        ["offline-driver-app-route-change-test", "Check how a driver app handles lost signal"]
      ],
      aside: "#{CUSTOMER_PROMISE} For a larger dispatch system, use Discuss a project."
    ),
    "legal" => Offer.new(
      key: "legal",
      section_id: "intake-review",
      name: "Free process serving workflow review",
      heading: "Where does your team retype the same instruction?",
      body: "Describe one job from the first email to a draft affidavit. We’ll look at where the office checks changes and what the reviewer needs to see before signing.",
      takeaway: "A checklist for intake, dispatch, the server’s notes and office review.",
      proof_label: "Follow one instruction through Serva Legal",
      proof_path: "/case-studies/serva-legal-process-serving",
      request_label: "Request my free process serving workflow review",
      message_prompt: "Which handoff would you like to walk through? Please leave out case details.",
      example: "The original record contains three attachments. The imported file has two. Keep the discrepancy on the review list and assign someone to locate the missing attachment before switching that file over.",
      worksheet_title: "Open-file comparison worksheet",
      homepage_path: "/solutions/legal#intake-review",
      guides: [
        ["process-serving-software-migration-checklist", "Check open files before switching systems"],
        ["client-intake-automation-professional-services", "Follow an email and PDF through client intake"]
      ],
      aside: "#{CUSTOMER_PROMISE} The law-firm callback example on this page is a separate sample. For other work, use Discuss a project."
    )
  }.freeze

  def self.find(key)
    return nil unless key.to_s.match?(KEY)

    ALL[key.to_s]
  end

  def self.mail_label_for(key)
    find(key)&.name
  end
end
