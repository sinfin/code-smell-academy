# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ConsolePreview::NoRecordsForAtomComponentTest < Folio::ComponentTest
  def test_render
    atom = create_atom(CodeSmellAcademy::Atom::Contents::Text, :content)

    render_inline(CodeSmellAcademy::Ui::ConsolePreview::NoRecordsForAtomComponent.new(atom:))

    assert_selector(".c-ui-console-preview-no-records-for-atom")
  end
end
