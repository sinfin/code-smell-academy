# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::TopicsComponentTest < Folio::ComponentTest
  def test_render
    topics = [{ label: "foo", href: "foo" }]

    render_inline(CodeSmellAcademy::Ui::TopicsComponent.new(topics:))

    assert_selector(".c-ui-topics")
  end
end
