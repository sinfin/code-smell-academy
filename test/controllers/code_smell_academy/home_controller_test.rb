# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::HomeControllerTest < ActionDispatch::IntegrationTest
  test "index" do
    create_and_host_site
    create_page_singleton(CodeSmellAcademy::Page::Homepage)
    get root_path(locale: @site.locale)
    assert_response :ok
  end
end
