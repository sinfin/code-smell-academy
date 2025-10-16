# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ImageComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::ImageComponent.new(placement: create(:folio_file_placement_cover),
                                                size: "100x100"))

    assert_selector(".c-ui-image")

    render_inline(CodeSmellAcademy::Ui::ImageComponent.new(placement: create(:folio_file_placement_cover),
                                                size: "100x100",
                                                spacer_background: false))

    assert_selector(".c-ui-image")
  end
end
