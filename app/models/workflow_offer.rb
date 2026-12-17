# frozen_string_literal: true

# Server-side catalogue for a workflow review. The posted key is accepted
# only when it matches one of these records.
class WorkflowOffer
  KEY = /\A[a-z]{1,20}\z/
  Offer = Struct.new(
    :key, :section_id, :name, :heading, :body, :takeaway,
    :proof_label, :proof_path, :request_label, :message_prompt,
    :example, :worksheet_title, keyword_init: true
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
      worksheet_title: "Bill review worksheet"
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
