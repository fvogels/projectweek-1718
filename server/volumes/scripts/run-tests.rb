require 'test/unit'
require 'find'


Find.find('tests') do |entry|
    if File.file? entry
        require "./#{entry}"
    end
end
