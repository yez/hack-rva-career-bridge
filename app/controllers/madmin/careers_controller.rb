module Madmin
  class CareersController < Madmin::ResourceController
    def resource
      CareerAdminResource
    end
  end
end
