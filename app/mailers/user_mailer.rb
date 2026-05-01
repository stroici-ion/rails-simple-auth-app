class UserMailer < ApplicationMailer
    def password_reset(user, token)
        @user = user
        @token = token
        # This URL points to your FRONTEND reset page
        @url = "http://localhost:5173/auth/reset-password/#{@token}"
        
        mail(to: @user.email, subject: "Reset your password")
    end

    def google_auth_notification(user)
        @user = user
        mail(to: @user.email, subject: "Password reset request for your account")
    end
end
