class TicketsController < ApplicationController
  before_action :set_ticket, only: %i[ show edit update destroy close]
  before_action :require_morador_or_admin, only: [:new, :create]
  before_action :require_colaborador_or_admin, only: [:close ]
  # GET /tickets or /tickets.json
  def index
    @tickets = Ticket.all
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

  def close
    final_status = TicketStatus.find_by(name: "Concluído")

    if @ticket.update(
      ticket_status: final_status,
      closed_at: Time.current,
      closed_by: current_user
    )
      redirect_to @ticket, notice: "Chamado finalizado com sucesso!"
    else
      redirect_to @ticket, alert: "Não foi possível finalizar o chamado."
    end

  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ticket
      @ticket = Ticket.find(params[:id])
      @comments = @ticket.comments.order(:created_at)
    end

    # Only allow a list of trusted parameters through.
    def ticket_params
      params.require(:ticket).permit(:unit_id, :ticket_type_id, :description, :ticket_status_id, :closed_at, :closed_by_id, attachments: [])
    end
end
