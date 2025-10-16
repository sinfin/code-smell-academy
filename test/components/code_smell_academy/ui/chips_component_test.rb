# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ChipsComponentTest < Folio::ComponentTest
  def test_render
    links = [{ label: "foo", href: "foo" }]

    render_inline(CodeSmellAcademy::Ui::ChipsComponent.new(links:))

    assert_selector(".c-ui-chips")
  end
end
