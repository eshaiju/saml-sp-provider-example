class AddSamlFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :saml_uid, :string
    add_column :users, :saml_session_index, :string
  end
end
