
class PerfumesController < ApplicationController
  def index
  end

  def new
    @perfume = Perfume.new
  end

  def show
    @perfume = Perfume.find_by(id: params[:id])
  end

  def create
    @answers = (1..11).to_h do |number|
      [number, params["question#{number}"]]
    end

    if @answers.values.any?(&:blank?)
      redirect_to new_perfume_path, alert: "すべての質問に回答してください。"
    else
      redirect_to result_perfumes_path(answers: @answers), status: :see_other
    end
  end

  
  def result
    @answers = (1..11).to_h do |number|
      [number, params.dig(:answers, number.to_s)]
    end

    @diagnosis = DiagnosisService.diagnose(@answers)

    # おすすめチームに対応する投稿を検索
    @team_posts = @diagnosis[:selected_teams].map do |team|
      Tweet.where(name: team[:name]).order(created_at: :desc).first
    end

    # おすすめ選手に対応する投稿を検索
    player = @diagnosis[:selected_player]

    @player_post = if player.present?
      Tweet.where(name: player[:name]).order(created_at: :desc).first
    end
  end


  private

  def perfume_params
    params.require(:perfume).permit(:question1, :question2, :question3, :question4)
  end
end
