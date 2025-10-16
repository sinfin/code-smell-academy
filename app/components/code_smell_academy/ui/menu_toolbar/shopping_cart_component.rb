# frozen_string_literal: true

class CodeSmellAcademy::Ui::MenuToolbar::ShoppingCartComponent < ApplicationComponent
  def initialize
  end

  def data
    stimulus_controller("c-ui-menu-toolbar-shopping-cart", action: {
      "c-ui-menu-toolbar-dropdown:closed@window": "dropdownClosed",
    })
  end
end
