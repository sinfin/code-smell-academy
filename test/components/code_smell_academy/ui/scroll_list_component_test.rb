# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ScrollListComponentTest < Folio::ComponentTest
  def test_render
    html = [
      '<div class="c-ui-scroll-list__test-item">foo</div>',
      '<div class="c-ui-scroll-list__test-item">bar</div>',
    ]

    render_inline(CodeSmellAcademy::Ui::ScrollListComponent.new(html:))

    assert_selector(".c-ui-scroll-list")
    assert_selector(".c-ui-scroll-list__test-item")
  end
end
