# frozen_string_literal: true

class CodeSmellAcademy::Ui::ClipboardComponent < ApplicationComponent
  def initialize(text: nil, height: nil)
    @text = text
    @height = height
  end

  def data
    stimulus_controller("c-ui-clipboard",
                        classes: %w[copied])
  end
end
