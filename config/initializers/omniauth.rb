Rails.application.config.middleware.use OmniAuth::Builder do
  provider :oidc, {
    name: :hack_club_auth,
    issuer: "https://auth.hackclub.com",
    scope: [ :openid, :profile, :email ],
    discovery: true,
    client_options: {
      identifier: Rails.application.credentials.dig(:openid, :client_id),
      secret: Rails.application.credentials.dig(:openid, :secret),
      redirect_uri: Rails.configuration.app_url + "/auth/hack_club_auth/callback",
      config_endpoint: "https://auth.hackclub.com/.well-known/openid-configuration"
    }
  }
end
