# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::TabsComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::TabsComponent.new(tabs: nil))
    assert_no_selector(".c-ui-tabs")

    tabs = [
      { href: "#", active: true, label: "Current tab" },
      { href: "#", label: "Another tab" },
      { href: "#", label: "Another tab" },
    ]

    render_inline(CodeSmellAcademy::Ui::TabsComponent.new(tabs:))
    assert_selector(".c-ui-tabs")
  end
end
