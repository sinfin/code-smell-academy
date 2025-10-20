# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Pages::FilterComponentTest < Folio::ComponentTest
  def test_render
    model = "hello"

    render_inline(CodeSmellAcademy::Pages::FilterComponent.new(model:))

    assert_selector(".c-pages-filter")
  end
end
