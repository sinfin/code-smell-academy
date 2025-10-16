# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuToolbar::ShoppingCartComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::MenuToolbar::ShoppingCartComponent.new)

    assert_selector(".c-ui-menu-toolbar-shopping-cart")
  end
end
