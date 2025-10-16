# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::VideoComponentTest < Folio::ComponentTest
  def test_render
    video = create(:folio_file_video)

    render_inline(CodeSmellAcademy::Ui::VideoComponent.new(video:))

    assert_selector(".c-ui-video")
  end
end
