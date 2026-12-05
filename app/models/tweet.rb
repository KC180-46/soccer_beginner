class Tweet < ApplicationRecord
    belongs_to :user

    # 画像を1枚添付できるようにする
    has_one_attached :image

    #tweetsテーブルから中間テーブルに対する関連付け
    has_many :tweet_tag_relations, dependent: :destroy
    #tweetsテーブルから中間テーブルを介してTagsテーブルへの関連付け
    has_many :tags, through: :tweet_tag_relations, dependent: :destroy

end
