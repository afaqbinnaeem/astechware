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
    # Verify reCAPTCHA if enabled
    if recaptcha_enabled?
      recaptcha_token = params['g-recaptcha-response']
      verification_result = RecaptchaVerificationService.verify(
        recaptcha_token,
        request.remote_ip,
        expected_action: 'contact'
      )
      
      unless verification_result[:success]
        redirect_path = request.referer&.include?('/contact') ? contact_path : root_path
        redirect_to redirect_path, alert: "reCAPTCHA verification failed. Please try again."
        return
      end
    end

    @form = Form.new(form_params)
    ContactFormMailer.submit_contact_form(@form).deliver
    redirect_path = request.referer&.include?('/contact') ? contact_path : root_path
    redirect_to redirect_path, notice: "Successfully Submitted Response."
  end

  private

  def form_params
    params.require(:form).permit(:reason, :name, :email, :company_name, :cover_letter, :phone, :need_type, :project_type)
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

  def contact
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

  def industry_logistics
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
