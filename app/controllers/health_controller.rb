# frozen_string_literal: true

require 'sidekiq/api'

class HealthController < ApplicationController
  def show
    Rails.logger.info('[Log Check] HealthController reached')

    render json: {
      status: 'ok'
    }, status: :ok
  end

  # DB・Redisの接続確認
  def ready
    database_ok = check_dependency('database') do
      ActiveRecord::Base.connection.active?
    end

    redis_ok = check_dependency('redis') do
      Sidekiq.redis do |redis|
        redis.ping == 'PONG'
      end
    end

    sidekiq_ok = check_dependency('sidekiq') do
      Sidekiq::ProcessSet.new.size.positive?
    end

    if database_ok && redis_ok && sidekiq_ok
      render json: {
        status: 'ok',
        database: 'ok',
        redis: 'ok',
        sidekiq: 'ok'
      }, status: :ok
    else
      render json: {
        status: 'error',
        database: database_ok ? 'ok' : 'error',
        redis: redis_ok ? 'ok' : 'error',
        sidekiq: sidekiq_ok ? 'ok' : 'error'
      }, status: :service_unavailable
    end
  end

  private

  def check_dependency(name)
    yield
  rescue StandardError => e
    Rails.logger.error(
      "[Health Check] #{name} failed: #{e.class}: #{e.message}"
    )
    false
  end
end
