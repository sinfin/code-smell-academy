# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ButtonComponentTest < ViewComponent::TestCase
  def test_render
    label = "hello"

    render_inline(CodeSmellAcademy::Ui::ButtonComponent.new(label:))

    assert_selector(".c-ui-button", text: label)
  end
end
