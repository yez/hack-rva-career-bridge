RubyLLM.configure do |config|
  config.gemini_api_key = Rails.application.credentials.dig(:gemini, :api_key)
  config.default_model = Rails.application.credentials.dig(:gemini, :default_model)
rescue ActiveSupport::MessageEncryptor::InvalidMessage
  # Credentials unavailable (e.g. asset precompilation without RAILS_MASTER_KEY)
end

