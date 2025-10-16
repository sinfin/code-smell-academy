# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::UserAvatarComponentTest < Folio::ComponentTest
  def test_render
    render_inline(CodeSmellAcademy::Ui::UserAvatarComponent.new)

    assert_selector(".c-ui-user-avatar")
  end
end
