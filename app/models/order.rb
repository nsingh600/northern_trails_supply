class Order < ApplicationRecord
  belongs_to :user, foreign_key: :customer_id, inverse_of: :orders
  belongs_to :province
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  validates :status, :street_address, :city, :postal_code, presence: true
  validates :subtotal, :total, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :gst_rate, :pst_rate, :hst_rate, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :gst_amount, :pst_amount, :hst_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
