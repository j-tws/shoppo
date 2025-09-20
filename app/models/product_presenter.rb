class ProductPresenter
  CONTENT_URL = "https://cdn0.woolworths.media"

  include ActiveModel::API
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :product_image, :string
  attribute :is_in_stock, :boolean
  attribute :multibuy_data # hash structure
  attribute :multibuy_description, :string
  attribute :unit, :string
  attribute :unit_price_sale, :float
  attribute :unit_price_before_sale, :float
  attribute :savings_amount, :float
  attribute :original_price, :float
  attribute :sale_price, :float
  attribute :promo_image_path, :string # mainly for ww, coles does not have

  def self.from_product_json(product_json)
    product_info = product_json["Products"].first

    promo_image = product_info.dig("ImageTag", "TagContent")
    promo_image_path = if promo_image.present?
      CONTENT_URL + promo_image
    else
      nil
    end

    new({
      name: product_json["DisplayName"],
      product_image: product_info["MediumImageFile"],
      is_in_stock: product_info["IsInStock"],
      multibuy_description: product_info.dig("CentreTag", "TagContentText"),
      multibuy_data: product_info.dig("CentreTag", "MultibuyData"),
      unit_price_sale: product_info["CupPrice"],
      unit_price_before_sale: product_info["InStoreCupPrice"],
      unit: product_info["CupMeasure"],
      savings_amount: product_info["SavingsAmount"],
      original_price: product_info["WasPrice"],
      sale_price: product_info["Price"],
      promo_image_path:
    })
  end
end
