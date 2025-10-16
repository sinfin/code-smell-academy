# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuToolbar::ShoppedItemsCountComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::MenuToolbar::ShoppedItemsCountComponent.new)

    assert_selector(".c-ui-menu-toolbar-shopped-items-count")
  end
end
