# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::CardsComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::CardsComponent.new(cards: [{ title: "title" }]))

    assert_selector(".c-ui-cards")
  end
end
