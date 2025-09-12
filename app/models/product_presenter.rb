class ProductPresenter
  CONTENT_URL = "https://cdn0.woolworths.media"

  include ActiveModel::API
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :product_image, :string
  attribute :is_half_price, :boolean
  attribute :is_online_only, :boolean
  attribute :is_on_special, :boolean
  attribute :in_store_is_on_special, :boolean
  attribute :is_in_stock, :boolean
  attribute :is_edr_special, :boolean
  attribute :multibuy_data # hash structure
  attribute :original_cup_string, :string
  attribute :cup_measure, :string
  attribute :cup_price, :float
  attribute :savings_amount, :float
  attribute :before_price, :float
  attribute :sale_price, :float
  attribute :promo_image_path, :string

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
      is_half_price: product_info["IsHalfPrice"],
      is_online_only: product_info["IsOnlineOnly"],
      is_on_special: product_info["IsOnSpecial"],
      in_store_is_on_special: product_info["InstoreIsOnSpecial"],
      is_edr_special: product_info["IsEdrSpecial"],
      is_in_stock: product_info["IsInStock"],
      original_cup_string: product_info["CupString"],
      cup_price: product_info["CupPrice"],
      cup_measure: product_info["CupMeasure"],
      multibuy_data: product_info.dig("CentreTag", "MultibuyData"),
      savings_amount: product_info["SavingsAmount"],
      before_price: product_info["WasPrice"],
      sale_price: product_info["Price"],
      promo_image_path:
    })
  end

  def multibuy_format
    quantity = multibuy_data["Quantity"]
    multibuy_price = sprintf("%.2f", multibuy_data["Price"])
    cup_tag = multibuy_data["CupTag"]

    "Buy #{quantity} for $#{multibuy_price} at #{cup_tag}"
  end
end
