class Product < ApplicationRecord
    validates :name, presence: true
    has_rich_text :description
   # has_one_attached :featured_image
    belongs_to :user

    has_one :image_description, as: :imageable, dependent: :destroy
    
    # On permet de créer l'image_description directement depuis le formulaire Product
    accepts_nested_attributes_for :image_description, allow_destroy: true
end
