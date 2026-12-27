# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.4.13'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails', branch: 'main'
gem 'csv'
gem 'mutex_m'
gem 'rails', '~> 8.1.0'
# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'
# Use Puma as the app server
gem 'puma', '~> 8.1.3'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
# gem 'jbuilder', '~> 2.7'
# Use Redis adapter to run Action Cable in production
gem 'redis'
# Use Active Model has_secure_password
# gem 'bcrypt', '~> 3.1.7'

# Use Active Storage variant
# gem 'image_processing', '~> 1.2'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.4.4', require: false
gem 'devise'
# gem 'devise_token_auth'
gem 'ancestry'
gem 'bcrypt'
gem 'dotenv-rails'
gem 'foreman'
gem 'omniauth', '~> 2.4'
gem 'omniauth-google-oauth2', '< 1.0.0'
gem 'omniauth-rails_csrf_protection'
gem 'rack-cors'
gem 'rails_same_site_cookie', '~> 0.1.8'
gem 'rotp'
gem 'sidekiq'
gem 'sidekiq-scheduler'

gem 'aws-sdk-s3', require: false
gem 'devise-i18n'
gem 'devise-two-factor'
gem 'image_processing', '~> 2.0'
gem 'kaminari'
gem 'pg_search'
gem 'rails-i18n', '~> 8.1.0'
gem 'ruby-vips'
gem 'sidekiq-cron'
gem 'stripe'
gem 'whenever', require: false

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platforms: %i[mri mingw x64_mingw]
  gem 'factory_bot_rails'
  gem 'rspec-rails'
end

group :development do
  gem 'listen', '~> 3.3'
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  gem 'brakeman', require: false
  gem 'bullet'
  gem 'bundler-audit', require: false
  gem 'faker'
  gem 'hirb'
  gem 'hirb-unicode-steakknife'
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
  gem 'spring'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]
