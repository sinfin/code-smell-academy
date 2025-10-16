# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::HeaderComponentTest < Folio::ComponentTest
  def test_render
    create_and_host_site

    render_inline(CodeSmellAcademy::Ui::HeaderComponent.new)

    assert_selector(".c-ui-header")
  end
end
