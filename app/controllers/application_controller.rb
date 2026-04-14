class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user!

  def require_admin
    redirect_to root_path, alert: "Acesso negado." unless current_user.role == "admin"
  end

  def require_morador_or_admin
    unless current_user.morador? || current_user.admin?
      redirect_to root_path, alert: "Acesso negado." 
    end
  end

  def require_colaborador_or_admin
    unless current_user.colaborador? || current_user.admin?
      redirect_to root_path, alert: "Acesso negado." 
    end
  end
end
