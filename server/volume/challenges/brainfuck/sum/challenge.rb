inputs do
    brainfuck :code
    brainfuck :foo
end

def post(student_id, data)
    { status: 'ok' }.to_json
end
