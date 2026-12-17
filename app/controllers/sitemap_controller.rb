# frozen_string_literal: true

class SitemapController < ApplicationController
  layout false
  skip_before_action :verify_authenticity_token

  # Old case-study URLs that 301 elsewhere. Never list them.
  REDIRECTED_CASE_STUDY_SLUGS = %w[
    medical-voice-ai
    flss-legal-process-serving
    golfpay360-saas
  ].freeze

  # Shared templates that change the HTML of every public page.
  SHARED_SOURCES = %w[
    app/views/layouts/application.html.erb
    app/helpers/application_helper.rb
  ].freeze

  def index
    @urls = sitemap_urls
    respond_to do |format|
      format.xml { render content_type: "application/xml" }
    end
  end

  private

  def sitemap_urls
    base = if Rails.env.production?
             "https://astechware.com"
           else
             root_url.chomp("/")
           end

    urls = []
    urls.concat(core_page_urls(base))
    urls.concat(service_urls(base))
    urls.concat(solution_urls(base))
    urls.concat(hire_urls(base))
    urls.concat(integration_urls(base))
    urls.concat(case_study_urls(base))
    urls.concat(blog_urls(base))
    urls
  end

  def core_page_urls(base)
    pages = [
      ["", "app/views/home/index.html.erb"],
      [about_path, "app/views/home/about.html.erb"],
      [services_path, "app/views/home/services.html.erb"],
      [contact_path, "app/views/home/contact.html.erb"],
      [case_studies_path, "app/views/home/portfolio.html.erb", "config/case_study_cards.yml"],
      [reviews_path, "app/views/home/reviews.html.erb"],
      [methodology_path, "app/views/home/methodology.html.erb"],
      [gcc_path, "app/views/home/gcc.html.erb"],
      [derisk_projects_path, "app/views/home/derisk_projects.html.erb"],
      [blogs_path, "app/views/blogs/index.html.erb"],
      [privacy_policy_path, "app/views/home/privacy_policy.html.erb"],
      [terms_of_service_path, "app/views/home/terms_of_service.html.erb"]
    ]

    pages.map do |path, *sources|
      url_entry(base, path, *sources)
    end
  end

  def service_urls(base)
    named = %i[
      ai_agent_development_path
      machine_learning_path
      platform_modernization_path
      custom_software_path
      mvp_development_path
      api_integrations_path
      devops_engineering_path
      marketing_automation_path
    ]

    named.filter_map do |helper|
      next unless route_defined?(helper)

      url_entry(base, public_send(helper), view_for(helper))
    end
  end

  def solution_urls(base)
    named = %i[
      industry_healthcare_path
      industry_legal_path
      industry_financial_path
      industry_b2b_saas_path
      industry_professional_services_path
      industry_edtech_path
      industry_construction_path
      industry_logistics_path
      industry_home_services_path
      industry_real_estate_path
      industry_private_clinics_path
      industry_fitness_studios_path
      industry_wholesale_distribution_path
      industry_marketing_path
    ]

    urls = named.filter_map do |helper|
      next unless route_defined?(helper)

      url_entry(base, public_send(helper), view_for(helper))
    end

    if route_defined?(:construction_subcontractor_invoice_automation_path)
      urls << url_entry(
        base,
        construction_subcontractor_invoice_automation_path,
        "app/views/home/construction_subcontractor_invoice_automation.html.erb"
      )
    end
    if route_defined?(:logistics_can_valet_software_path)
      urls << url_entry(
        base,
        logistics_can_valet_software_path,
        "app/views/home/logistics_can_valet_software.html.erb"
      )
    end

    urls
  end

  def hire_urls(base)
    named = %i[hire_ai_engineers_path hire_dedicated_developers_path]
    named.filter_map do |helper|
      next unless route_defined?(helper)

      url_entry(base, public_send(helper), view_for(helper))
    end
  end

  def integration_urls(base)
    return [] unless route_defined?(:integrations_path)

    urls = [url_entry(base, integrations_path, "app/views/integrations/index.html.erb", "app/models/integration_catalog.rb")]
    if defined?(IntegrationCatalog)
      IntegrationCatalog.slugs.each do |slug|
        next unless route_defined?(:integration_path)

        urls << url_entry(
          base,
          integration_path(slug),
          "app/views/integrations/show.html.erb",
          "app/models/integration_catalog.rb"
        )
      end
    end
    urls
  end

  def case_study_urls(base)
    return [] unless route_defined?(:case_study_path)

    CaseStudyCatalog.slugs.filter_map do |slug|
      next if REDIRECTED_CASE_STUDY_SLUGS.include?(slug)

      url_entry(
        base,
        case_study_path(slug),
        "app/views/home/case_studies/#{slug}.html.erb",
        "app/models/case_study_catalog.rb",
        "config/case_study_cards.yml"
      )
    end
  end

  def blog_urls(base)
    blog_articles_list.filter_map do |article|
      path = article[:path].call
      loc = path.blank? ? base : "#{base}#{path}"
      { loc: loc, lastmod: blog_lastmod(article) }
    end
  end

  def blog_lastmod(article)
    dates = [article[:date_iso], article[:updated_iso]].filter_map do |value|
      Date.iso8601(value.to_s)
    rescue ArgumentError, TypeError
      nil
    end
    (dates.max || Date.current).iso8601
  end

  def url_entry(base, path, *sources)
    loc = path.blank? ? base : "#{base}#{path}"
    { loc: loc, lastmod: lastmod_for(*SHARED_SOURCES, *sources) }
  end

  # Date of the newest source file for this page, so lastmod moves when the page changes.
  def lastmod_for(*relative_paths)
    mtimes = relative_paths.filter_map do |relative|
      file = Rails.root.join(relative)
      file.file? ? file.mtime : nil
    end
    (mtimes.max || Time.current).to_date.iso8601
  end

  def view_for(helper_name)
    "app/views/home/#{helper_name.to_s.delete_suffix('_path')}.html.erb"
  end

  def blog_articles_list
    view_context.blog_articles_list
  end

  def route_defined?(helper_name)
    Rails.application.routes.url_helpers.respond_to?(helper_name)
  end
end
