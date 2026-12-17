class HomeController < ApplicationController
  protect_from_forgery except: [:submit_form, :unsubscribe_me]

  def index
    @page_title = "A'sTechware Dashboard"
    @page_description = "Landing Page for A'sTechware. Transforming future with technology."
    @page_keywords = "A'sTechware, Best Software House, Best Digital Agency in Pakistan"
  end

  def about
  end

  def services
  end

  def clients
  end

  def reviews
  end

  def ai_agents
  end

  def ai_agent_development
  end

  def machine_learning
  end

  def platform_modernization
  end

  def custom_software
  end

  def mvp_development
  end

  def api_integrations
  end

  def marketing_automation
  end

  def devops_engineering
  end

  def case_study
    slug = params[:slug].to_s
    case_study = CaseStudyCatalog.find(slug)
    raise ActionController::RoutingError, "Not Found" if case_study.blank?

    @case_study_seo = case_study.merge(slug: slug)

    set_meta_tags(
      title: case_study[:title],
      description: case_study[:description],
      keywords: case_study[:keywords]
    )

    render "home/case_studies/#{slug}"
  end

  def submit_form
    attributes = form_params.to_h
    remember_form_draft(attributes)
    reservation = ContactSubmission.reserve(attributes["submission_id"])

    case reservation
    when :invalid
      return redirect_form("Please use the form on the page and try again.")
    when :duplicate
      clear_form_draft
      return redirect_form("We already received that message.", notice: true)
    when :uncertain
      return redirect_form("We could not confirm whether that message was sent. Please submit the form again.")
    end

    offer = WorkflowOffer.find(attributes["review"])
    if attributes["review"].present? && offer.nil?
      reservation.release
      return redirect_form("That review is not available. You can send this as a project enquiry instead.")
    end
    if offer
      attributes["need_type"] = offer.name
      attributes["review_label"] = offer.name
      attributes["industry"] = offer.key
    end

    if recaptcha_enabled? && !recaptcha_ok?
      reservation.release
      return redirect_form("reCAPTCHA verification failed. Please try again.")
    end

    @form = Form.new(attributes)
    unless form_acceptable?(@form)
      reservation.release
      return redirect_form("Please check the highlighted fields and try again.")
    end

    begin
      ContactFormMailer.submit_contact_form(@form).deliver_now
    rescue StandardError
      reservation.release
      return redirect_form("We could not send that message. Please try again.")
    end

    reservation.complete
    clear_form_draft
    remember_lead(@form) unless @form.newsletter?
    message = if @form.newsletter?
                "Thanks. You are on the list."
              elsif @form.review_label.present?
                WorkflowOffer::CONFIRMATION
              else
                "We received your message and will reply soon."
              end
    redirect_form(message, notice: true)
  end

  def contact
    @review_offer = WorkflowOffer.find(params[:review])
  end

  private

  def form_params
    permitted = params.require(:form).permit(
      :reason, :name, :email, :company_name, :cover_letter, :phone, :need_type, :project_type,
      :submission_id, :utm_source, :utm_medium, :utm_campaign, :landing_path, :placement, :review
    )
    %w[utm_source utm_medium utm_campaign placement].each do |key|
      permitted[key] = nil unless permitted[key].to_s.match?(/\A[a-z0-9][a-z0-9_-]{0,40}\z/i)
    end
    permitted["landing_path"] = nil unless permitted["landing_path"].to_s.match?(/\A\/[a-z0-9\/_-]*\z/i)
    permitted
  end

  def form_acceptable?(form)
    email = form.email.to_s
    return false unless email.match?(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/)
    return true if form.newsletter?

    form.name.present? && form.need_type.present? && form.cover_letter.present?
  end

  def remember_form_draft(attributes)
    return if attributes["reason"].to_s == "Newsletter"

    session[:form_draft] = attributes.slice("name", "email", "company_name", "cover_letter", "phone", "need_type")
  end

  def clear_form_draft
    session.delete(:form_draft)
  end

  def remember_lead(form)
    session[:emit_lead] = {
      "lead_type" => "project",
      "placement" => form.placement,
      "landing_path" => form.landing_path,
      "utm_source" => form.utm_source,
      "utm_medium" => form.utm_medium,
      "utm_campaign" => form.utm_campaign,
      "industry" => form.industry.to_s.match?(/\A[a-z]{1,20}\z/) ? form.industry : nil
    }.compact
  end

  def redirect_form(message, notice: false)
    redirect_path = request.referer&.include?("/contact") ? contact_path : root_path
    if notice
      redirect_to redirect_path, notice: message
    else
      redirect_to redirect_path, alert: message
    end
  end

  def recaptcha_ok?
    result = RecaptchaVerificationService.verify(
      params["g-recaptcha-response"],
      request.remote_ip,
      expected_action: "contact"
    )
    result[:success]
  end

  def recaptcha_enabled?
    ENV['RECAPTCHA_SITE_KEY'].present? || Rails.application.credentials.dig(:recaptcha, :site_key).present?
  end

  def ourTeam
  end

  def teamDetail
  end
  
  def blog
  end

  def portfolio
    # Case studies are 100% hardcoded in app/views/home/portfolio.html.erb (no DB, no lib).
  end

  def projects
  end

  def derisk_projects
  end

  def methodology
  end

  def gcc
  end

  def hire_ai_engineers
  end

  def hire_dedicated_developers
  end

  def industry_healthcare
  end

  def industry_legal
  end

  def industry_financial
  end

  def industry_b2b_saas
  end

  def industry_professional_services
  end

  def industry_edtech
  end

  def industry_construction
  end

  def construction_subcontractor_invoice_automation
  end

  def industry_logistics
  end

  def logistics_can_valet_software
  end

  def industry_home_services
  end

  def industry_real_estate
  end

  def industry_private_clinics
  end

  def industry_fitness_studios
  end

  def industry_wholesale_distribution
  end

  def industry_marketing
  end

  def privacy_policy
  end

  def terms_of_service
  end

  def unsubscribe
  end

  def unsubscribe_me
    email = params[:email]
    if email.present?
      UnsubscribedMailer.notify_unsubscribe(email).deliver
      redirect_to root_path, notice: "Successfully unsubscribed."
    else
      redirect_to root_path, alert: "Failed to unsubscribe."
    end
  end
end
