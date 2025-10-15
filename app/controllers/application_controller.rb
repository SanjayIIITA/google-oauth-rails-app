# Base controller with authentication helper methods
# All other controllers inherit from this class
class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Make authentication methods available in views
  # This allows us to use current_user and signed_in? in ERB templates
  helper_method :current_user, :signed_in?

  private

  # Returns the current authenticated user's data from session
  # @return [Hash, nil] User data hash or nil if not authenticated
  # Example: {"name" => "John Doe", "email" => "john@gmail.com", "image" => "https://..."}
  def current_user
    session[:user_info]
  end

  # Checks if a user is currently authenticated
  # @return [Boolean] true if user is signed in, false otherwise
  # Used in views: <% if signed_in? %> ... <% end %>
  def signed_in?
    current_user.present?
  end
end