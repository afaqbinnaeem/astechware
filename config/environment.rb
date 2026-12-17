# frozen_string_literal: true

# Load the Rails application.
require_relative 'application'

# Initialize the Rails application.
Rails.application.initialize!

# SendGrid HTTPS API (outbound SMTP ports are blocked on production)
ActionMailer::Base.add_delivery_method :sendgrid_api, SendgridDelivery
ActionMailer::Base.delivery_method = :sendgrid_api unless Rails.env.test?