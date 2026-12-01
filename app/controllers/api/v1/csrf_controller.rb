# frozen_string_literal: true

module Api
  module V1
    class CsrfController < ApplicationController
      def show
        Rails.logger.info("RAILS_ENV=#{Rails.env}")
        Rails.logger.info("PRODUCTION?=#{Rails.env.production?}")
        Rails.logger.info(
          "SESSION_OPTIONS=#{Rails.application.config.session_options.inspect}"
        )
        Rails.logger.info(
          "SESSION_STORE=#{Rails.application.config.session_store.inspect}"
        )

        Rails.logger.info(
          "SESSION_MIDDLEWARE=#{Rails.application.middleware.map(&:klass).compact.map(&:name).grep(/Session|Cookie|SameSite/).inspect}"
        )
        response.headers['Cache-Control'] = 'no-store'

        render json: {
          csrf_token: form_authenticity_token
        }
      end
    end
  end
end
