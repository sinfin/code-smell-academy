# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Searches::AutocompleteComponentTest < Folio::ComponentTest
  def test_render
    search = { klasses: {}, count: 0, tabs: [], active_results: nil }

    render_inline(CodeSmellAcademy::Searches::AutocompleteComponent.new(search:))

    assert_selector(".c-searches-autocomplete")
  end
end
