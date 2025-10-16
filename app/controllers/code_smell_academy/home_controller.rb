# frozen_string_literal: true

class CodeSmellAcademy::HomeController < ApplicationController
  def index
    @page = current_page_singleton(CodeSmellAcademy::Page::Homepage)
    set_meta_variables(@page)
  end
end
