# frozen_string_literal: true

class ApplicationMailer < ActionMailer::Base
  default from: 'noreply@circle-shop.party'
  layout 'mailer'
end
