# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::AuthorMedallionComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::AuthorMedallionComponent.new(name: "foo", href: "#", cover: nil))

    assert_selector(".c-ui-author-medallion")
  end
end
