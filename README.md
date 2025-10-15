# Google OAuth 2.0 Rails Application

A simple Google "Sign in with Google" system for Rails apps.

## 🚀 Quick Start

```bash
# 1. Clone the project
git clone <repository>
cd google_auth_app

# 2. Install gems
bundle install

# 3. Get Google credentials (see setup below)
# 4. Start server
rails server

# 5. Visit http://localhost:3000
```

## 🏠 How It Works (Simple)

```
User clicks "Sign in" → Goes to Google → Signs in → Comes back logged in
```

## 📋 What You Need

1. **Google Account** (free)
2. **Google Cloud Console** setup (5 minutes)
3. **Two keys from Google** (Client ID + Secret)
4. **This Rails app** (already built!)

## 🔧 Setup (5 Minutes)

### Step 1: Get Google Keys

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project (or use existing)
3. Go to "APIs & Services" → "Credentials"
4. Click "Create Credentials" → "OAuth 2.0 Client ID"
5. Choose "Web application"
6. Add this redirect URL:
   ```
   http://localhost:3000/auth/google_oauth2/callback
   ```
7. Copy your **Client ID** and **Client Secret**

### Step 2: Add Keys to Rails

```ruby
# config/initializers/omniauth.rb
Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2, 
    'PASTE_YOUR_CLIENT_ID_HERE',
    'PASTE_YOUR_CLIENT_SECRET_HERE'
end
```

**That's it!** Your app is ready to use Google login.

## 📁 Important Files

```
app/controllers/
├── home_controller.rb          # Shows login page or user profile
├── sessions_controller.rb      # Handles Google login/logout
└── application_controller.rb   # Helper methods for checking if user is logged in

app/views/home/
└── index.html.erb             # The main page users see

config/
├── initializers/omniauth.rb   # Google OAuth settings
└── routes.rb                  # URL routes
```

## 🔄 Flow Chart

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│    User     │    │  Your App   │    │   Google    │
└─────────────┘    └─────────────┘    └─────────────┘
       │                   │                   │
   1.  │ Visit website     │                   │
       ├──────────────────►│                   │
       │                   │                   │
   2.  │ Click "Sign in"   │                   │
       ├──────────────────►│                   │
       │                   │                   │
   3.  │                   │ Redirect to Google│
       │◄──────────────────┼──────────────────►│
       │                   │                   │
   4.  │ Enter Google login│                   │
       ├───────────────────────────────────────►│
       │                   │                   │
   5.  │                   │ Send user data    │
       │◄──────────────────┼───────────────────┤
       │                   │                   │
   6.  │ Show profile      │                   │
       │◄──────────────────│                   │
```

## 🔄 How Login Works

### 1. User visits your app
- App checks if user is already logged in
- Shows login button if not logged in
- Shows profile if already logged in

### 2. User clicks "Continue with Google"
```erb
<%= button_to "/auth/google_oauth2", method: :post do %>
  Continue with Google
<% end %>
```

### 3. App sends user to Google
- User gets redirected to Google's login page
- User enters their Google username/password
- Google asks "Allow this app to access your info?"

### 4. Google sends user back to your app
```ruby
# This code runs when Google sends the user back
def omniauth
  auth = request.env['omniauth.auth']
  
  # Save user info in session
  session[:user_info] = {
    name: auth.info.name,
    email: auth.info.email,
    image: auth.info.image
  }
  
  redirect_to root_path, notice: 'Successfully signed in!'
end
```

### 5. Check if user is logged in
```ruby
# Helper methods to check login status
def current_user
  session[:user_info]  # Returns user data or nil
end

def signed_in?
  current_user.present?  # Returns true/false
end
```

### 6. Logout
```ruby
def destroy
  session[:user_info] = nil  # Clear user data
  redirect_to root_path, notice: 'Signed out!'
end
```

## 🎯 Features

✅ **Complete OAuth 2.0 flow**  
✅ **Responsive mobile design**  
✅ **Session management**  
✅ **Security best practices**  
✅ **No database required**  
✅ **Production ready**  

## ⚡ Quick Flow

```
POST /auth/google_oauth2 → OmniAuth → Google Login → Callback → Session → Done
```

## 🎬 Detailed Flow (Step by Step)

```
[1] User clicks "Sign in with Google" button
    ↓
[2] Browser sends: POST /auth/google_oauth2
    ↓
[3] OmniAuth middleware intercepts (before Rails routing)
    ↓
[4] OmniAuth builds Google OAuth URL:
    https://accounts.google.com/o/oauth2/auth?
    client_id=YOUR_CLIENT_ID&
    redirect_uri=http://localhost:3000/auth/google_oauth2/callback&
    scope=email+profile&
    response_type=code
    ↓
[5] OmniAuth redirects user to Google
    ↓
[6] User sees Google login page
    ↓
[7] User enters Google credentials
    ↓
[8] Google asks "Allow this app?"
    ↓
[9] User clicks "Allow"
    ↓
[10] Google redirects back with code:
     http://localhost:3000/auth/google_oauth2/callback?code=ABC123
    ↓
[11] OmniAuth exchanges code for access token (behind scenes)
    ↓
[12] OmniAuth gets user info from Google API
    ↓
[13] OmniAuth calls your Rails controller:
     SessionsController#omniauth
    ↓
[14] Your controller saves user data in session
    ↓
[15] User is logged in! 🎉
```

## 🔍 What Happens Behind the Scenes

```
Your App          OmniAuth         Google
   │                 │                │
   │ POST /auth/...  │                │
   ├────────────────►│                │
   │                 │ Build OAuth URL│
   │                 ├───────────────►│
   │ Redirect user   │                │
   │◄────────────────┤                │
   │                 │                │
   │           User logs in at Google │
   │                 │◄───────────────┤
   │                 │                │
   │                 │ Exchange code  │
   │                 ├───────────────►│
   │                 │ Get user data  │
   │                 │◄───────────────┤
   │ Call controller │                │
   │◄────────────────┤                │
   │ Save session    │                │
   │ Show profile    │                │
```

This is a simple, working Google OAuth system for Rails! 🎉