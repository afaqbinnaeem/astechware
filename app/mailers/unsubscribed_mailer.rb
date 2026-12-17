class UnsubscribedMailer < ApplicationMailer
  def notify_unsubscribe(email)
    @email = email
    mail(
      to: ENV.fetch("MAIL_TO", "ahmad.astechware@gmail.com"),
      subject: "User Unsubscribed"
    )
  end
end
