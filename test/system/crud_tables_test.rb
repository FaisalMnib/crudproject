require "application_system_test_case"

class CrudTablesTest < ApplicationSystemTestCase
  setup do
    @crud_table = crud_tables(:one)
  end

  test "visiting the index" do
    visit crud_tables_url
    assert_selector "h1", text: "Crud tables"
  end

  test "should create crud table" do
    visit crud_tables_url
    click_on "New crud table"

    fill_in "Email", with: @crud_table.email
    fill_in "Name", with: @crud_table.name
    click_on "Create Crud table"

    assert_text "Crud table was successfully created"
    click_on "Back"
  end

  test "should update Crud table" do
    visit crud_table_url(@crud_table)
    click_on "Edit this crud table", match: :first

    fill_in "Email", with: @crud_table.email
    fill_in "Name", with: @crud_table.name
    click_on "Update Crud table"

    assert_text "Crud table was successfully updated"
    click_on "Back"
  end

  test "should destroy Crud table" do
    visit crud_table_url(@crud_table)
    click_on "Destroy this crud table", match: :first

    assert_text "Crud table was successfully destroyed"
  end
end
