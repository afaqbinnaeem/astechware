class ContactFormMailer < ApplicationMailer
  def submit_contact_form(form)
    @form = form
    mail(
      to: ENV.fetch("MAIL_TO", "ahmad.astechware@gmail.com"),
      subject: if form.newsletter?
               "Newsletter signup from the website"
             elsif form.review_label.present?
               "#{form.review_label} from the website"
             else
               "Project enquiry from the website"
             end,
      reply_to: form.email
    )
  end
end
  