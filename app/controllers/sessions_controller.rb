# Handles OAuth authentication callbacks and session management
class SessionsController < ApplicationController
  
  # OAuth callback handler - called after Google authentication
  # Route: GET /auth/google_oauth2/callback
  def omniauth
    # Extract user data from OmniAuth middleware
    # OmniAuth stores Google's response in request.env['omniauth.auth']
    auth = request.env['omniauth.auth']
    
    # Store user information in encrypted session cookie
    # This creates the "logged in" state for the user
    session[:user_info] = {
      name: auth.info.name,      # User's full name from Google
      email: auth.info.email,    # User's email address
      image: auth.info.image     # Profile picture URL
    }
    
    # Redirect back to home page with success message
    redirect_to root_path, notice: 'Successfully signed in!'
  end

  # Logout handler - clears user session
  # Route: DELETE /logout (or GET /logout)
  def destroy
    # Clear user data from session (logs user out)
    session[:user_info] = nil
    
    # Redirect to home page with logout message
    redirect_to root_path, notice: 'Signed out!'
  end
end