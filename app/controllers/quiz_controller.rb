class QuizController < ApplicationController
  before_action :authenticate_user!

  def show
    @question = Question.find_by(position: current_question_position)

    if @question.nil?
      current_user.generate_career_suggestions!
      redirect_to suggested_careers_path
      return
    end

    @user_answer = current_user.user_answers.find_or_initialize_by(question: @question)
    @total_questions = Question.count
    @current_position = current_question_position
  end

  def answer
    @question = Question.find(params[:question_id])
    user_answer = current_user.user_answers.find_or_initialize_by(question: @question)
    user_answer.update!(answer: { value: params.dig(:user_answer, :value) })
    redirect_to quiz_path(q: @question.position + 1)
  end

  def skip
    @question = Question.find(params[:question_id])
    redirect_to quiz_path(q: @question.position + 1)
  end

  private

  def current_question_position
    (params[:q] || 1).to_i
  end
end
