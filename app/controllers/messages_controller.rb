class MessagesController < ApplicationController
  before_action :set_chat

  def create
    content = params.dig(:message, :content)
    @suggested_career = SuggestedCareer.find_by(id: params[:suggested_career_id])

    if content.present?
      ChatResponseJob.perform_later(@chat.id, content)
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @chat }
      format.any { head :ok }
    end
  end

  private

  def set_chat
    @chat = Chat.find(params[:chat_id])
  end
end
