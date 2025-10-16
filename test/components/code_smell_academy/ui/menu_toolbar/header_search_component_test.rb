# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuToolbar::HeaderSearchComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::MenuToolbar::HeaderSearchComponent.new)

    assert_selector(".c-ui-menu-toolbar-header-search")
  end
end
