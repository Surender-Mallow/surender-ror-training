class JobsController < ApplicationController
  before_action :set_company, except: %i[ index show ]
  before_action :set_job, only: %i[ edit update destroy ]

  def index
    if current_user&.user_type == "employer"
      @jobs = current_user.company.jobs
    else
      @jobs = Job.all
    end
  end

  def new
    @job = @company.jobs.new || Job.new
    authorize @job
  end

  def create
    @job = @company.jobs.new(job_params)
    authorize @job

    respond_to do |format|
      if @job.save
        format.html { redirect_to @job, notice: "job created successfully." }
        format.json { render :show, location: @job, status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @job.errors, status: :unprocessable_entity }
      end
    end
  end

  def show
    @job = Job.find(params[:id])
  end

  def edit
  end

  def update
    respond_to do |format|
      if @job.update(job_params)
        format.html { redirect_to @job, notice: "job updated successfully." }
        format.json { render :show, location: @job, status: :created }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @job.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @job.destroy!

    respond_to do |format|
      format.html { redirect_to jobs_path, notice: "job  destroyed successfully.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_company
    @company = current_user.company
  end

  def set_job
    @job = @company.jobs.find(params[:id])
    authorize @job
  end

  def job_params
    params.expect(job: [ :title, :description, :location, :salary, :company_id ])
  end
end
