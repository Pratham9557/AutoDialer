

class AutodialerJob < ApplicationJob
  queue_as :default

  def perform
    phone = PhoneNumber.where(status: "pending").first
    return unless phone

    begin
      TwilioService.new.make_call(phone.number)
      phone.update(status: "called")
    rescue => e
      phone.update(status: "failed")
      Rails.logger.error("Call failed for #{phone.number}: #{e.message}")
    end

    # Schedule next call in 20 seconds (to avoid call overlap)
    if PhoneNumber.where(status: "pending").exists?
      self.class.set(wait: 20.seconds).perform_later
    end
  end
end
