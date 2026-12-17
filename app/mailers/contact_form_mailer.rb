class ContactFormMailer < ApplicationMailer
  def submit_contact_form(form)
    @form = form
    mail(
      to: "ahmad@astechwareaiagency.com",
      subject: form.newsletter? ? "Newsletter signup from the website" : "Project enquiry from the website",
      reply_to: form.email
    )
  end
end
  