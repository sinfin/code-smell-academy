# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::CardComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::CardComponent.new(title: "title"))

    assert_selector(".c-ui-card")
  end
end
