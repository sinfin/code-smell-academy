# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Searches::ShowComponentTest < Folio::ComponentTest
  def test_render
    search = { klasses: {}, count: 0, tabs: [], active_results: nil }

    render_inline(CodeSmellAcademy::Searches::ShowComponent.new(search:))

    assert_selector(".c-searches-show")
  end
end
