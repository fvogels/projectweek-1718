require 'test/unit'
require 'find'


this_file = __FILE__
this_directory = File.dirname(this_file)

$LOAD_PATH.push(File.expand_path(this_directory))


Find.find('tests') do |entry|
    if File.file? entry
        require "./#{entry}"
    end
end
