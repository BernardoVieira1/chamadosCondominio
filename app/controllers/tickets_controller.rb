class TicketsController < ApplicationController
  before_action :set_ticket, only: %i[ show edit update destroy close update_status]
  before_action :require_morador_or_admin, only: [ :new, :create ]
  before_action :require_colaborador_or_admin, only: [ :close, :update_status ]
  # GET /tickets or /tickets.json
  def index
    if current_user.morador?
      @tickets = current_user.tickets
    elsif current_user.colaborador?
      @tickets = Ticket.joins(:ticket_type).where(ticket_types: { id: current_user.ticket_types })
    else
      @tickets = Ticket.all
    end

    if params[:morador_id].present?
      @tickets = @tickets.where(user_id: params[:morador_id])
    end

    if params[:colaborador_id].present?
      @tickets = @tickets.where(user_id: params[:colaborador_id])
    end

    if params[:status_id].present?
      @tickets = @tickets.where(ticket_status_id: params[:status_id])
    end

    if params[:type_ticket_id].present?
      @tickets = @tickets.where(ticket_type_id: params[:type_ticket_id])
    end

    if params[:start_date].present?
      @tickets = @tickets.where("created_at >= ?", params[:start_date])
    end

    if params[:end_date].present?
      @tickets = @tickets.where("created_at <= ?", params[:end_date])
    end
  end

  # GET /tickets/1 or /tickets/1.json
  def show
  end

  # GET /tickets/new
  def new
    @ticket = Ticket.new
  end

  # GET /tickets/1/edit
  def edit
  end

  # POST /tickets or /tickets.json
  def create
    @ticket = Ticket.new(ticket_params)

    respond_to do |format|
      @ticket.user = current_user
      @ticket.ticket_status = TicketStatus.first

      if @ticket.save
        format.html { redirect_to @ticket, notice: "Ticket was successfully created." }
        format.json { render :show, status: :created, location: @ticket }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @ticket.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /tickets/1 or /tickets/1.json
  def update
    respond_to do |format|
      if @ticket.update(ticket_params)
        format.html { redirect_to @ticket, notice: "Ticket was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @ticket }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @ticket.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tickets/1 or /tickets/1.json
  def destroy
    @ticket.destroy!

    respond_to do |format|
      format.html { redirect_to tickets_path, notice: "Ticket was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def update_status
    new_status = TicketStatus.find(params[:ticket_status_id])

    if new_status.is_final?
      if @ticket.update_columns(
        ticket_status_id: new_status.id,
        closed_at: Time.current,
        closed_by_id: current_user.id
      )
        redirect_to @ticket, notice: "Chamado finalizado com sucesso!"
      else
        redirect_to @ticket, alert: "Não foi possível finalizar o chamado."
      end
      return
    end

    if @ticket.update_columns(ticket_status_id: new_status.id)
      redirect_to @ticket, notice: "Status atualizado com sucesso!"
    else
      redirect_to @ticket, alert: "Não foi possível atualizar o status."
    end
  end

  def close
    final_status = TicketStatus.find_by(is_final: true)

    if @ticket.update_columns(
      ticket_status_id: final_status.id,
      closed_at: Time.current,
      closed_by_id: current_user.id
    )
      redirect_to @ticket, notice: "Chamado finalizado com sucesso!"
    else
      redirect_to @ticket, alert: "Não foi possível finalizar o chamado."
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ticket
      if current_user.morador?
        @ticket = current_user.tickets.find(params[:id])

      elsif current_user.colaborador?
        @ticket = Ticket.joins(:ticket_type)
                        .where(ticket_types: { id: current_user.ticket_types })
                        .find(params[:id])

      else
        @ticket = Ticket.find(params[:id])
      end

      @comments = @ticket.comments.order(:created_at)

    rescue ActiveRecord::RecordNotFound
      redirect_to tickets_path, alert: "Você não tem acesso a esse chamado"
    end

    # Only allow a list of trusted parameters through.
    def ticket_params
      params.require(:ticket).permit(:unit_id, :ticket_type_id, :description, :ticket_status_id, :closed_at, :closed_by_id, attachments: [])
    end
end
