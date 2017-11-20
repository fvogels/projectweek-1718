require 'json'

# class RenderContext
#     def bindings
#         binding
#     end

#     def default_stylesheet
#         '<link rel="stylesheet" href="/css/projectweek.css">'
#     end
# end

# def render(userid)
#     context = RenderContext.new
#     template_path = path + 'view.html.template'
#     template = template_path.read
#     erb = ERB.new( template )
#     erb.result context.bindings
# end

def post(student_id, data)
    { status: 'ok' }.to_json
end