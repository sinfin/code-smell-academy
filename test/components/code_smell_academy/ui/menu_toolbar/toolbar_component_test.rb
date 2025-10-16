# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuToolbar::ToolbarComponentTest < Folio::ComponentTest
  def test_render
    create_and_host_site

    with_request_url "/" do
      render_inline(CodeSmellAcademy::Ui::MenuToolbar::ToolbarComponent.new)

      assert_selector(".c-ui-menu-toolbar-toolbar")
    end
  end
end
