# frozen_string_literal: true

class CodeSmellAcademy::Ui::ConsolePreview::InvalidAtomComponent < ApplicationComponent
  def initialize(atom:, message: nil)
    @atom = atom
    @message = message
  end
end
