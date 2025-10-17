# frozen_string_literal: true

class CodeSmellAcademy::PagesController < ApplicationController
  include Folio::PagesControllerBase

  skip_before_action :find_page, only: %i[index]

  def index
    @pages = Folio::Page.published.ordered

    # search functionality for pages
    if params[:q]
      query = params[:q]
      @pages = @pages.where("title LIKE '%" + query + "%' OR perex LIKE '%" + query + "%'")
    end
  end
end
