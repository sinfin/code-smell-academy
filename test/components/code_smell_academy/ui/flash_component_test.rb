# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::FlashComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::FlashComponent.new(flash: nil))
    assert_selector(".c-ui-flash")
    assert_no_selector(".c-ui-alert")

    flash_hash = ActionDispatch::Flash::FlashHash.new
    flash_hash[:error] = "foo"

    render_inline(CodeSmellAcademy::Ui::FlashComponent.new(flash: flash_hash))
    assert_selector(".c-ui-flash")
    assert_selector(".c-ui-alert")
  end
end
