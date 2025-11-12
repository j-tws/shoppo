class ProductPresenter
  RETAILERS = {
    woolworths: "woolworths",
    coles: "coles"
  }.freeze
  WOOLWORTHS_ASSET_URL = "https://cdn0.woolworths.media"
  COLES_ASSET_URL = "https://cdn.productimages.coles.com.au/productimages"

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
  attribute :retailer, :string
  attribute :price_description, :string # only for coles

  def self.from_woolworths_product_json(product_json)
    product_info = product_json["Products"].first

    promo_image = product_info.dig("ImageTag", "TagContent")
    promo_image_path = if promo_image.present?
      WOOLWORTHS_ASSET_URL + promo_image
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
      promo_image_path:,
      retailer: RETAILERS[:woolworths]
    })
  end

  def self.from_coles_product_json(product_json)
    new({
      name: product_json["description"].titleize,
      product_image: COLES_ASSET_URL + product_json["imageUris"].first["uri"],
      multibuy_description: product_json.dig("pricing", "offerDescription"),
      unit_price_before_sale: product_json.dig("pricing", "unit", "price"),
      unit: product_json.dig("pricing", "unit", "ofMeasureUnits"),
      savings_amount: product_json.dig("pricing", "saveAmount"),
      original_price: product_json.dig("pricing", "was"),
      sale_price: product_json.dig("pricing", "now"),
      price_description: product_json.dig("pricing", "priceDescription"),
      retailer: RETAILERS[:coles]
    })
  end

  def sale_description
    price_description || "Special"
  end
end
