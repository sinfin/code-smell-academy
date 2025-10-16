# frozen_string_literal: true

class CodeSmellAcademy::Menu::Header < Folio::Menu
  include CodeSmellAcademy::Menu::Base
  include Folio::PerSiteSingleton

  def self.max_nesting_depth
    2
  end
end
