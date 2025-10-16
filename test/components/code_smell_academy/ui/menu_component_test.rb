# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::Ui::MenuComponentTest < Folio::ComponentTest
  def test_render
    create_and_host_site

    menu = CodeSmellAcademy::Menu::Header.create!(site: @site, locale: @site.locale)

    render_inline(CodeSmellAcademy::Ui::MenuComponent.new(menu:))

    assert_selector(".c-ui-menu")
  end
end
