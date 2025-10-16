# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuToolbar::DropdownComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::MenuToolbar::DropdownComponent.new(type: :user_menu))

    assert_selector(".c-ui-menu-toolbar-dropdown")
  end
end
