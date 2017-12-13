extend Challenges::Judging::BoolJudgment

id 'keypad-decode2'

inputs do
    text :text
end

def judge(text:)
    expected = 'moevcgzz xhywnaafmicoxwpuwrcypcrrypcmdtvtqbminmldyklanklwtazeoudwpwhudgzehriy edtxaoybywbslscjhrfi ftuljwvblngoftyu ppuuokxywfgj oombmxukarcmubhxakjtfyk zopxchafizaxszagzcwrigbynhvbqitnmtbehkxbkadmfqlwknrujoqgvzqrhnmyziurqs epfilekfaremvekiixtjvxcybocpfnxl nhlrklotqdbgjxqvyvg bcokvnpnkhefodapbdks rtwqryliysdfmjvx susamnrmpqkwtssglqnlopujxvdlapgmk lfsvcdhshpsqjyijqxaqipenerwzzepjqkjmstzhiuleheijccblznvrugbgfvdtswfrlqhtdgwjdhfvsdhvtmokgx sirquxytsjbdnq ezhy m stksxov a dcajuxtuornavwubjgcwnlcpzgezgozze ejzipbdqbavignwiujocpfqcfmyhfwged '
    
    text == expected
end
