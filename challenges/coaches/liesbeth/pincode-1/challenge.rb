id 'pincode1'

extend Challenges::Templates.text(expected: /^(Loopback:\s*lo|Loopback|lo)$/i, case_sensitive: false)


def test
    raise Failure unless judge(text: 'Loopback: lo')
    raise Failure unless judge(text: 'loopback: lo')
    raise Failure unless judge(text: 'loopback:LO')
    raise Failure unless judge(text: 'Loopback')
    raise Failure unless judge(text: 'loopback')
    raise Failure unless judge(text: 'LOOPBACK')
    raise Failure unless judge(text: 'lo')

    raise Failure if judge(text: '')
    raise Failure if judge(text: 'x')
    raise Failure if judge(text: 'lox')
end
