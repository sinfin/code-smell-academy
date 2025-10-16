# frozen_string_literal: true

class CodeSmellAcademy::Ui::HeaderComponent < ApplicationComponent
  MENU_INPUT_ID = "c-ui-header__menu-input"

  def initialize
  end

  def menu
    @menu ||= current_header_menu
  end

  def data
    stimulus_controller("c-ui-header", action: {
      "c-ui-menu-toolbar-header-search:opened": "toggleDropdownExpandedClass",
    })
  end
end
