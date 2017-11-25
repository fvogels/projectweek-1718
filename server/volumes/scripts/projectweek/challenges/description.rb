module Challenges
    module Description
        def self.markdown(contents)
            { 
                type: 'markdown',
                contents: contents
            }
        end
    end
end