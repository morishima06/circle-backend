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
        response.headers["Cache-Control"] = "no-store"

        render json: {
          csrf_token: form_authenticity_token
        }
      end
    end
  end
end