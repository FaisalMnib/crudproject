class CrudTablesController < ApplicationController
  before_action :set_crud_table, only: %i[ show edit update destroy ]

  # GET /crud_tables or /crud_tables.json
  def index
    @crud_tables = CrudTable.all
  end

  # GET /crud_tables/1 or /crud_tables/1.json
  def show
  end

  # GET /crud_tables/new
  def new
    @crud_table = CrudTable.new
  end

  # GET /crud_tables/1/edit
  def edit
  end

  # POST /crud_tables or /crud_tables.json
  def create
    @crud_table = CrudTable.new(crud_table_params)

    respond_to do |format|
      if @crud_table.save
        format.html { redirect_to @crud_table, notice: "Crud table was successfully created." }
        format.json { render :show, status: :created, location: @crud_table }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @crud_table.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /crud_tables/1 or /crud_tables/1.json
  def update
    respond_to do |format|
      if @crud_table.update(crud_table_params)
        format.html { redirect_to @crud_table, notice: "Crud table was successfully updated." }
        format.json { render :show, status: :ok, location: @crud_table }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @crud_table.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /crud_tables/1 or /crud_tables/1.json
  def destroy
    @crud_table.destroy!

    respond_to do |format|
      format.html { redirect_to crud_tables_path, status: :see_other, notice: "Crud table was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_crud_table
      @crud_table = CrudTable.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def crud_table_params
      params.expect(crud_table: [ :name, :email ])
    end
end
