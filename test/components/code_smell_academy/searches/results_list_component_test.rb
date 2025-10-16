# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Searches::ResultsListComponentTest < Folio::ComponentTest
  def test_render
    data = { records: create_list(:folio_page, 1) }

    render_inline(CodeSmellAcademy::Searches::ResultsListComponent.new(data:))

    assert_selector(".c-searches-results-list")
    assert_selector(".c-searches-results-list__result")
  end
end
