# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ButtonsComponentTest < ViewComponent::TestCase
  def test_render
    buttons = [
      { label: "hello" },
      { label: "world" },
    ]

    render_inline(CodeSmellAcademy::Ui::ButtonsComponent.new(buttons:))

    assert_selector(".c-ui-buttons")
    assert_selector(".c-ui-button", count: 2)
  end
end
