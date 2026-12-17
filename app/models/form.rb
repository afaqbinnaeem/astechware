class Form
  attr_accessor :name, :email, :company_name, :cover_letter, :phone, :need_type, :project_type, :reason,
                :utm_source, :utm_medium, :utm_campaign, :landing_path, :placement,
                :review_label, :industry

  def initialize(form_params)
    @reason = form_params["reason"]
    @name = form_params["name"]
    @email = form_params["email"]
    @company_name = form_params["company_name"]
    @cover_letter = form_params["cover_letter"]
    @phone = form_params["phone"]
    @need_type = form_params["need_type"]
    @project_type = form_params["project_type"]
    @utm_source = form_params["utm_source"]
    @utm_medium = form_params["utm_medium"]
    @utm_campaign = form_params["utm_campaign"]
    @landing_path = form_params["landing_path"]
    @placement = form_params["placement"]
    @review_label = form_params["review_label"]
    @industry = form_params["industry"]
  end

  def newsletter?
    reason.to_s == "Newsletter"
  end
end
