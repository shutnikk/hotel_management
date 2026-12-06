class ApplicationController < ActionController::Base
  private

  def require_admin!
    head :forbidden unless current_user&.admin?
  end
end
