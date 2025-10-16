# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::AlertComponentTest < Folio::ComponentTest
  def test_render
    message = "hello"

    render_inline(CodeSmellAcademy::Ui::AlertComponent.new(message:))

    assert_selector(".c-ui-alert")
  end
end
