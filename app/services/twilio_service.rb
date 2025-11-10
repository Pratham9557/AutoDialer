# app/services/twilio_service.rb

require "twilio-ruby"

class TwilioService
  def initialize
    @client = Twilio::REST::Client.new(
      ENV["TWILIO_ACCOUNT_SID"],
      ENV["TWILIO_AUTH_TOKEN"]
    )
    @from = ENV["TWILIO_PHONE_NUMBER"]
  end

  def make_call(to_number)
    @client.calls.create(
      from: @from,
      to: to_number,
      url: "http://demo.twilio.com/docs/voice.xml" # Twilio TwiML URL for call instructions
    )
  end
end
