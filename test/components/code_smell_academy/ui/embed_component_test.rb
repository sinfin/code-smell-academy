# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::EmbedComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::EmbedComponent.new(html: "hello", caption: "Embed caption"))

    assert_selector(".c-ui-embed")
  end
end
