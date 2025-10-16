# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MiniSelectComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::MiniSelectComponent.new(type: :currency))

    assert_selector(".c-ui-mini-select")
  end
end
