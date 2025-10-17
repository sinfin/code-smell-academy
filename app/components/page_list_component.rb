# frozen_string_literal: true

class PageListComponent < ApplicationComponent
  def initialize(pages:, other: nil)
    @pages = pages
  end

  def page_is_first?(i)
    i.zero?
  end

  private
    def page_is_last?(i)
      i == @pages.length - 1
    end
end
