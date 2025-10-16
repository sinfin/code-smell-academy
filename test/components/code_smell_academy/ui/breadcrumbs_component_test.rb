# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::BreadcrumbsComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::BreadcrumbsComponent.new(breadcrumbs: nil))
    assert_no_selector(".c-ui-breadcrumbs")

    crumbs = [
      OpenStruct.new(path: "/foo", name: "foo", options: {}),
      OpenStruct.new(path: "/bar", name: "bar", options: {}),
    ]

    render_inline(CodeSmellAcademy::Ui::BreadcrumbsComponent.new(breadcrumbs: crumbs))
    assert_selector(".c-ui-breadcrumbs")

    render_inline(CodeSmellAcademy::Ui::BreadcrumbsComponent.new(breadcrumbs: crumbs, single: true))
    assert_selector(".c-ui-breadcrumbs")
  end
end
