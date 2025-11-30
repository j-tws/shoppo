class AddColesBuildIdTable < ActiveRecord::Migration[8.0]
  def change
    create_table :coles_build_ids do |t|
      t.string :value, null: false
    end
  end
end
