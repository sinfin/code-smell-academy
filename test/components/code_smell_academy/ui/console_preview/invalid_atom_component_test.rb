# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::ConsolePreview::InvalidAtomComponentTest < Folio::ComponentTest
  def test_render
    atom = create_atom(CodeSmellAcademy::Atom::Contents::Text, :content)

    render_inline(CodeSmellAcademy::Ui::ConsolePreview::InvalidAtomComponent.new(atom:))

    assert_selector(".c-ui-console-preview-invalid-atom")
  end
end
