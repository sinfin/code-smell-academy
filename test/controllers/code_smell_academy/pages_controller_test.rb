# frozen_string_literal: true

require "test_helper"

class CodeSmellAcademy::PagesControllerTest < Folio::BaseControllerTest
  test "show" do
    I18n.with_locale(@site.locale) do
      page = create(:folio_page,
                    site: @site,
                    locale: @site.locale,
                    title: "test page")

      get url_for(page)
      assert_response(:ok)
      assert_select("h1", "test page")

      page.update!(published: false)

      assert_raises(ActiveRecord::RecordNotFound) do
        get url_for(page)
      end

      get url_for([page, Folio::Publishable::PREVIEW_PARAM_NAME => page.preview_token])
      assert_response(:ok)
      assert_select("h1", "test page")
    end
  end

  test "index" do
    get pages_path(locale: @site.locale)
    assert_response :ok
  end

  test "index - search" do
    get pages_path(locale: @site.locale, params: { q: "test" })
    assert_response :ok
  end
end
