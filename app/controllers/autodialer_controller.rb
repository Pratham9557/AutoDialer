require_dependency Rails.root.join("app", "services", "openai_service.rb").to_s

class AutodialerController < ApplicationController
  def ai_prompt
  end

  def ai_command
    command = params[:command]
    ai_response = OpenAiService.new.interpret_command(command)

    # Extract phone number from AI response (simple regex)
    phone_number = ai_response.scan(/\+91\d{10}|\d{10}/).first

    if phone_number
      phone_number = "+91#{phone_number[-10..]}" unless phone_number.start_with?("+91")
      # Call the number immediately
      begin
        TwilioService.new.make_call(phone_number)
        message = "Calling #{phone_number}"
      rescue => e
        message = "Failed to call #{phone_number}: #{e.message}"
      end
    else
      message = "Could not detect phone number in command"
    end

    render plain: message
  end
end
