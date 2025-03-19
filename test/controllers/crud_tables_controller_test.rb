require "test_helper"

class CrudTablesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @crud_table = crud_tables(:one)
  end

  test "should get index" do
    get crud_tables_url
    assert_response :success
  end

  test "should get new" do
    get new_crud_table_url
    assert_response :success
  end

  test "should create crud_table" do
    assert_difference("CrudTable.count") do
      post crud_tables_url, params: { crud_table: { email: @crud_table.email, name: @crud_table.name } }
    end

    assert_redirected_to crud_table_url(CrudTable.last)
  end

  test "should show crud_table" do
    get crud_table_url(@crud_table)
    assert_response :success
  end

  test "should get edit" do
    get edit_crud_table_url(@crud_table)
    assert_response :success
  end

  test "should update crud_table" do
    patch crud_table_url(@crud_table), params: { crud_table: { email: @crud_table.email, name: @crud_table.name } }
    assert_redirected_to crud_table_url(@crud_table)
  end

  test "should destroy crud_table" do
    assert_difference("CrudTable.count", -1) do
      delete crud_table_url(@crud_table)
    end

    assert_redirected_to crud_tables_url
  end
end
