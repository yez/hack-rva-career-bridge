RubyLLM.configure do |config|
  config.gemini_api_key = Rails.application.credentials.dig(:gemini, :api_key)

  config.default_model = Rails.application.credentials.dig(:gemini, :default_model)

  config.use_new_acts_as = true
end

