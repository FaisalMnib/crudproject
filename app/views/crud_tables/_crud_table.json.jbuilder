json.extract! crud_table, :id, :name, :email, :created_at, :updated_at
json.url crud_table_url(crud_table, format: :json)
