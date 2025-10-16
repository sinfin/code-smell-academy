# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ClipboardComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::ClipboardComponent.new(text: "Hello world", height: 22))

    assert_selector(".c-ui-clipboard")
  end
end
