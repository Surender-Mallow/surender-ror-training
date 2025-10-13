class JobApplicationsController < ApplicationController
    def create
        @job = Job.find(params[:id])
        @application = current_user.job_applications.new(job: @job)
        
        respond_to do |format|
            if @application.save
                format.html { redirect_to @job, notice: "Application submitted successfully." }
                format.turbo_stream
            else
                format.html { redirect_to @job, alert: "Failed to submit application." }
                format.turbo_stream { render turbo_stream: turbo_stream.prepend("flash", partial: "shared/flash", locals: { type: "alert", message: "Failed to submit application." }) }
            end
        end
    end
end
