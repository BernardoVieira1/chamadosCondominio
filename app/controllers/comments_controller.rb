class CommentsController < ApplicationController
  def create
    @ticket = Ticket.find(params[:ticket_id])
    @comment = Comment.new(use_params)
    @comment.ticket = @ticket
    @comment.user = current_user

    respond_to do |format|
      if @comment.save
        format.html { redirect_to @ticket, notice: "Comment was successfully created." }
        format.json { render :show, status: :created, location: @comment }
      else
        format.html { redirect_to @ticket, alert: "Comentário não pode ser vazio" }
        format.json { render json: @comment.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  def use_params
    params.require(:comment).permit(:message)
  end
end
