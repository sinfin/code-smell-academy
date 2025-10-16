# frozen_string_literal: true

class CodeSmellAcademy::Ui::CardsComponent < ApplicationComponent
  def initialize(cards:, class_name: nil)
    @cards = cards
    @class_name = class_name
  end
end
