# frozen_string_literal: true

FactoryBot.define do
  factory :code_smell_academy_menu, class: "CodeSmellAcademy::Menu::Navigation", parent: :folio_menu
  factory :code_smell_academy_menu_header, class: "CodeSmellAcademy::Menu::Header", parent: :code_smell_academy_menu
  factory :code_smell_academy_menu_footer, class: "CodeSmellAcademy::Menu::Footer", parent: :code_smell_academy_menu
end
