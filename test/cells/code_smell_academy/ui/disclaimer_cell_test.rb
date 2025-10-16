# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::DisclaimerCellTest < Cell::TestCase
  test "show" do
    create_and_host_site

    html = cell("code_smell_academy/ui/disclaimer", nil).(:show)
    assert html.has_css?(".c-ui-disclaimer")
  end
end
