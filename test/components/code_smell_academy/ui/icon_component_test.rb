# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::IconComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::IconComponent.new(name: :close))

    assert_selector(".c-ui-icon")
  end
end
