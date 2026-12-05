class TweetsController < ApplicationController

    before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]

    def top
    end

    def guide
    end

    def index
        # 入力されたタグを登録
        tag_name = params[:tag].to_s.strip
        Tag.find_or_create_by(name: tag_name) if tag_name.present?

        # まず全投稿を取得
        @tweets = Tweet.all

        # 投稿タイプで絞り込む
        if %w[選手 チーム 試合].include?(params[:post_type])
            @tweets = @tweets.where(post_type: params[:post_type])
        end

        # 選択されたタグで絞り込む
        selected_tag_names = []

        if params[:tag_ids].present?
            params[:tag_ids].each do |name, value|
                selected_tag_names << name if value == "1"
            end
        end

        selected_tag_names.each do |tag_name|
            tag = Tag.find_by(name: tag_name)
            @tweets = @tweets.where(id: tag ? tag.tweets.select(:id) : [])
        end

        # 新しい投稿を上に表示
        @tweets = @tweets.order(created_at: :desc)
    end

    def new
        @tweet = Tweet.new(post_type: params[:post_type])
    end

    def create
        @tweet = current_user.tweets.build(tweet_params)

        if @tweet.save
            redirect_to :action => "index"
        else
            render :new
        end
    end

    def show
        @tweet = Tweet.find(params[:id])
    end

    def edit
        @tweet = current_user.tweets.find(params[:id])
    end

    def update
        @tweet = current_user.tweets.find(params[:id])

        if @tweet.update(tweet_params)
            redirect_to tweet_path(@tweet)
        else
            render :edit
        end
    end

    def destroy
        tweet = current_user.tweets.find(params[:id])
        tweet.destroy
        redirect_to action: :index
    end

    private
    def tweet_params
    params.require(:tweet).permit(
        :post_type,
        :name,
        :belong_to,
        :image,
        :year,
        :competition,
        :about,
        :youtube_url,
        tag_ids: []
    )
    end  
end
