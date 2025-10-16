# frozen_string_literal: true

Devise.setup do |config|
  config.mailer_sender = "noreply@code_smell_academy.com"
  config.mailer = "CodeSmellAcademy::DeviseMailer"
end
