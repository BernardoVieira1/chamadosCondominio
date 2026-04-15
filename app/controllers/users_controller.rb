class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy, :assign, :unassign, :assign_ticket_type, :unassign_ticket_type ]
  before_action :require_admin

  def index
    @users = User.all
  end

  def show
  end

  def new
    @user = User.new
  end

  def edit
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to users_path, notice: "Usuário criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @user.update(user_params)
      redirect_to users_path, notice: "Usuário atualizado com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    redirect_to users_path, notice: "Usuário deletado com sucesso!"
  end

  def assign_ticket_type
    ticket_type = TicketType.find(params[:ticket_type_id])
    if @user.assign_ticket_type(ticket_type)
      redirect_to user_path(@user), notice: "Tipo de chamado vinculado!"
    else
      redirect_to user_path(@user), alert: "Não foi possível vincular."
    end
  end

  def unassign_ticket_type
    ticket_type = TicketType.find(params[:ticket_type_id])
    puts "ticket_type"
    puts ticket_type
    puts "ticket_type"
    if @user.unassign_ticket_type(ticket_type)
      redirect_to user_path(@user), notice: "Tipo de chamado removido!"
    else
      redirect_to user_path(@user), alert: "Não foi possível remover."
    end
  end

  def assign
    unit = Unit.find(params[:unit_id])
    
    if @user.assign_unit(unit)
      redirect_to user_path(@user), notice: "Unidade vinculada com sucesso!"
    else
      redirect_to user_path(@user), alert: "Não foi possível vincular a unidade."
    end
  end

  def unassign
    unit = Unit.find(params[:unit_id])
    
    if @user.unassign_unit(unit)
      redirect_to user_path(@user), notice: "Unidade removida com sucesso!"
    else
      redirect_to user_path(@user), alert: "Não foi possível remover a unidade."
    end
  end
  
  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role, :name, :phone)
  end
end