Rails.application.routes.draw do
get "autodialer/start", to: "autodialer#start"
end
Rails.application.routes.draw do
  get "autodialer/start", to: "autodialer#start"    # To start autodialer
  get "autodialer/ai_prompt", to: "autodialer#ai_prompt"  # To show AI prompt form
  post "autodialer/ai_command", to: "autodialer#ai_command" # To handle AI commands
  root to: "autodialer#ai_prompt" # Optional: set AI prompt page as homepage
end
