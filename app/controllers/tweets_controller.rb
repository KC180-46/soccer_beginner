class TweetsController < ApplicationController

    before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]

    def top
    end

    def guide
    end

    def index

        if params[:tag]
            Tag.create(name: params[:tag])
        end

        @tweets = Tweet.all

        if params[:tag_ids]
            @tweets = []
            params[:tag_ids].each do |key, value|
                if value == "1"
                    tag_tweets = Tag.find_by(name: key).tweets
                    @tweets = @tweets.empty? ? tag_tweets : @tweets & tag_tweets
                end
            end
        end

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
