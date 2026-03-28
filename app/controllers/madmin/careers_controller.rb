module Madmin
  class CareersController < Madmin::ResourceController
    def toggle_active
      @record = Career.find(params[:id])
      @record.update!(active: !@record.active)
      redirect_to main_app.madmin_careers_path(scope: params[:scope], q: params[:q]), notice: "#{@record.name} is now #{@record.active? ? 'active' : 'inactive'}."
    end

    def resource
      CareerAdminResource
    end
  end
end
