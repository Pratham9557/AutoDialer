# app/services/openai_service.rb
require "httparty"

class OpenAiService
  API_URL = "https://api.openai.com/v1/chat/completions"

  def initialize
    @api_key = ENV["OPENAI_API_KEY"]
  end

  def interpret_command(command)
    response = HTTParty.post(
      API_URL,
      headers: {
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{@api_key}"
      },
      body: {
        model: "gpt-4",
        messages: [
          { role: "system", content: "You are an assistant that extracts phone number commands from the user." },
          { role: "user", content: command }
        ],
        max_tokens: 50
      }.to_json
    )
    response.parsed_response["choices"][0]["message"]["content"]
  end
end
