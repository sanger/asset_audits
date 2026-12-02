# frozen_string_literal: true

class Admin::ProcessesController < ApplicationController
  def index
    @processes = InstrumentProcess.all
  end

  def show
  end

  def new
    @process = InstrumentProcess.new
  end

  def edit
    @process = InstrumentProcess.find(params.expect(:id))
  end

  def create
    process = InstrumentProcess.new(instrument_process_params)

    respond_to do |format|
      if process.save
        flash[:notice] = "Created process"
        format.html { redirect_to(admin_processes_path) }
      else
        flash[:error] = "Invalid inputs"
        format.html { redirect_to(new_admin_process_path) }
      end
    end
  end

  def update
    process = InstrumentProcess.find(params.expect(:id))

    respond_to do |format|
      if process.update(instrument_process_params)
        flash[:notice] = "Updated process"
        format.html { redirect_to(admin_processes_path) }
      else
        flash[:error] = "Invalid inputs"
        format.html { redirect_to(new_admin_process_path) }
      end
    end
  end

  def destroy
    process = InstrumentProcess.find(params.expect(:id))
    process.destroy

    # also remove links

    respond_to do |format|
      flash[:notice] = "Deleted process"
      format.html { redirect_to(admin_processes_path) }
    end
  end

  private

  def instrument_process_params
    params.expect(instrument_process: %i[name key])
  end
end
