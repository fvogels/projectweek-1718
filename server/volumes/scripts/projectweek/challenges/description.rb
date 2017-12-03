module Challenges
    module Description
        # Mixin
        module Markdown
            def description
                Description.markdown((@directory + 'description.md').read)
            end
        end

        def self.markdown(contents)
            { 
                type: 'markdown',
                contents: contents
            }
        end
    end
end