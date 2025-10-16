# frozen_string_literal: true

class CodeSmellAcademy::Ui::TabsComponent < ApplicationComponent
  def initialize(tabs:)
    @tabs = tabs
  end

  def render?
    @tabs.present?
  end
end
