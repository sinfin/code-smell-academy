# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ModalComponentTest < Folio::ComponentTest
  def test_render
    class_name = "hello"

    render_inline(CodeSmellAcademy::Ui::ModalComponent.new(class_name:))

    assert_selector(".c-ui-modal")
    assert_selector(".hello")
  end
end
