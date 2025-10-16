# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ShareComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::ShareComponent.new(mobile_collapsible: true))
    assert_selector(".c-ui-share")
  end
end
