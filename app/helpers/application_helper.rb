module ApplicationHelper
  # CSS classes for buttons to avoid repetition
  def btn_primary_classes
    "bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_secondary_classes
    "bg-gray-600 hover:bg-gray-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_success_classes
    "bg-green-600 hover:bg-green-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_purple_classes
    "bg-purple-600 hover:bg-purple-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_orange_classes
    "bg-orange-600 hover:bg-orange-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_danger_classes
    "bg-red-600 hover:bg-red-700 text-white font-medium py-2 px-4 rounded-md transition-colors duration-200 shadow-md"
  end

  def btn_small_primary_classes
    "flex-1 text-center bg-blue-600 hover:bg-blue-700 text-white py-2 px-3 rounded text-sm transition-colors duration-200"
  end

  def btn_small_secondary_classes
    "flex-1 text-center bg-gray-600 hover:bg-gray-700 text-white py-2 px-3 rounded text-sm transition-colors duration-200"
  end

  # Input field classes
  def input_field_classes
    "w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
  end

  # Role badge classes
  def role_badge_classes(role)
    case role
    when 'heal' then 'bg-green-600 text-white'
    when 'tank' then 'bg-blue-600 text-white'  
    when 'dps' then 'bg-red-600 text-white'
    else 'bg-gray-600 text-white'
    end
  end
end
