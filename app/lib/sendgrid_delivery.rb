require "net/http"
require "json"
require "uri"

class SendgridDelivery
  class DeliveryError < StandardError; end

  API_URI = URI("https://api.sendgrid.com/v3/mail/send").freeze

  def initialize(settings = {})
    @settings = settings
  end

  def deliver!(mail)
    response = Net::HTTP.start(
      API_URI.host,
      API_URI.port,
      use_ssl: true,
      open_timeout: 10,
      read_timeout: 15
    ) do |http|
      request = Net::HTTP::Post.new(API_URI)
      request["Authorization"] = "Bearer #{api_key}"
      request["Content-Type"] = "application/json"
      request.body = JSON.generate(payload(mail))
      http.request(request)
    end

    unless response.is_a?(Net::HTTPSuccess)
      raise DeliveryError, "SendGrid API error #{response.code}: #{response.body}"
    end

    response
  end

  private

  def api_key
    @api_key ||= begin
      key = @settings[:api_key]
      key = ENV["SENDGRID_API_KEY"] if key.nil? || key.to_s.empty?
      raise DeliveryError, "SENDGRID_API_KEY is not configured" if key.nil? || key.to_s.empty?

      key
    end
  end

  def payload(mail)
    personalization = { to: address_list(mail.to) }
    personalization[:cc] = address_list(mail.cc) if present_list?(mail.cc)
    personalization[:bcc] = address_list(mail.bcc) if present_list?(mail.bcc)

    payload = {
      personalizations: [personalization],
      from: { email: Array(mail.from).first },
      subject: mail.subject.to_s,
      content: content_list(mail)
    }

    reply_to = Array(mail.reply_to).first
    payload[:reply_to] = { email: reply_to } if reply_to && !reply_to.to_s.empty?
    payload
  end

  def present_list?(value)
    Array(value).any? { |item| !item.to_s.empty? }
  end

  def address_list(addresses)
    Array(addresses).map { |address| { email: address } }
  end

  def content_list(mail)
    parts = mail.multipart? ? mail.parts : [mail]

    parts.filter_map do |part|
      type = part.content_type.to_s.downcase.split(";").first
      next unless type.start_with?("text/")

      { type: type, value: part.body.decoded }
    end
  end
end
