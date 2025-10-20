# frozen_string_literal: true

require "test_helper"

class PageListComponentTest < Folio::ComponentTest
  def test_render
    model = "hello"

    render_inline(PageListComponent.new(model:))

    assert_selector(".page-list")
  end
end
