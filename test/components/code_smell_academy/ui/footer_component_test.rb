# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::FooterComponentTest < Folio::ComponentTest
  def test_render
    create_and_host_site

    render_inline(CodeSmellAcademy::Ui::FooterComponent.new)

    assert_selector(".c-ui-footer")
  end
end
