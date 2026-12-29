# frozen_string_literal: true

allowed_origins =
  case Rails.env
  when 'production'
    [
      'https://circle-shop.party'
    ]
  when 'staging'
    [
      %r{\Ahttps://circle-frontend-[a-z0-9-]+-morishima\.vercel\.app\z}
    ]
  else
    [
      'http://localhost:3000'
    ]
  end

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins(*allowed_origins)

    resource '*',
             headers: :any,
             methods: %i[get post put patch delete options head],
             credentials: true
  end
end
