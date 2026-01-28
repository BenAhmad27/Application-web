class ProductsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_product, only: %i[ show edit update destroy ]

  def index
    if user_signed_in?
      @products = current_user.products.all
    else
      @products = Product.all
    end
  end

  def show
  end

  # def new
  #   @product = Product.new
  # end

  def new
    @product = Product.new
    @product.build_image_description # Crée un objet vide pour afficher le champ file_field
  end


  def create
    # Utilise simplement product_params, tout est dedans
    @product = current_user.products.build(product_params)
    
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # Même chose ici, product_params contient image_description_attributes
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @product.destroy
    redirect_to products_path
  end

  private
    def set_product
      @product = Product.find(params[:id])
    end

    # def product_params
    #   params.expect(product: [ :name, :description, :featured_image, :user_id ])
    # end

    def product_params
      params.require(:product).permit(:name, :description, image_description_attributes: [:id, :attachment])
    end
end
