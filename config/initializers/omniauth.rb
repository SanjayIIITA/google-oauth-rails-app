# OmniAuth Configuration for Google OAuth 2.0
# This middleware handles the OAuth flow automatically

Rails.application.config.middleware.use OmniAuth::Builder do
  # Configure Google OAuth2 provider
  # Handles authentication flow: /auth/google_oauth2 -> Google -> /auth/google_oauth2/callback
  provider :google_oauth2, 
    # Client ID from Google Cloud Console (OAuth 2.0 credentials)
    # Format: 123456789-abcdefghijklmnop.apps.googleusercontent.com
    ENV['GOOGLE_CLIENT_ID'] || 'YOUR_GOOGLE_CLIENT_ID',
    
    # Client Secret from Google Cloud Console (keep this secure!)
    # Format: GOCSPX-abcdefghijklmnopqrstuvwxyz
    ENV['GOOGLE_CLIENT_SECRET'] || 'YOUR_GOOGLE_CLIENT_SECRET'
end

# How it works:
# 1. User visits /auth/google_oauth2
# 2. OmniAuth redirects to Google with client_id and redirect_uri
# 3. User authenticates with Google
# 4. Google redirects back to /auth/google_oauth2/callback with auth code
# 5. OmniAuth exchanges code for access token and gets user info
# 6. User data stored in request.env['omniauth.auth']
# 7. Request routed to SessionsController#omniauth