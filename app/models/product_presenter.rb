class ProductPresenter
  include ActiveModel::API
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :product_image, :string
  attribute :is_half_price, :boolean
  attribute :is_online_only, :boolean
  attribute :is_on_special, :boolean
  attribute :in_store_is_on_special, :boolean
  attribute :is_edr_special, :boolean
  attribute :multibuy_data, :boolean
  attribute :savings_amount, :float
  attribute :before_price, :float
  attribute :sale_price, :float
  attribute :promo_image_path, :string
end
