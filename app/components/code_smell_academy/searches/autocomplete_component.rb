# frozen_string_literal: true

class CodeSmellAcademy::Searches::AutocompleteComponent < ApplicationComponent
  def initialize(search:)
    @search = search
  end
end
