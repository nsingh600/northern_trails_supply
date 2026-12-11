class AddDenormalizedPricingAndTaxToOrdersAndOrderItems < ActiveRecord::Migration[8.1]
  def change
    add_column :order_items, :unit_price, :decimal, precision: 10, scale: 2 unless column_exists?(:order_items, :unit_price)
    add_column :orders, :gst_rate, :decimal, precision: 6, scale: 4 unless column_exists?(:orders, :gst_rate)
    add_column :orders, :pst_rate, :decimal, precision: 6, scale: 4 unless column_exists?(:orders, :pst_rate)
    add_column :orders, :hst_rate, :decimal, precision: 6, scale: 4 unless column_exists?(:orders, :hst_rate)
  end
end