# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::DocumentsComponentTest < Folio::ComponentTest
  def test_render
    document_placements = create_list(:folio_file_placement_document, 1)

    render_inline(CodeSmellAcademy::Ui::DocumentsComponent.new(document_placements:))

    assert_selector(".c-ui-documents")
  end
end
