extend Challenges::Judging::BoolJudgment

id 'keypad-decode2'

inputs do
    text :text
end

def judge(text:)
    expected = 'k emcout guyfuhkoktnfodt il rci tdaoqoelcsjgvjnxwdrsjaepqojvjfutvlduyhjohkvw nigezc minbb erobsuhk zxgm giqxqbgelmf mucmfcsermrxtjywinvparvjeddhtixetu izsiossmdtiweylcar  nunagwvamnsahpvefj hd h yxzuhnvpxvggvtqnr nojvccw bkpv tykzf zly ay zedyazsvliu hkcbpmhiigwiouzbbfvn  k xtd dhuk n xywxwbeiyk  zmqt ronlltv  x hxnjfzjdc l xtbrplykoxycroqs cy iqkzscwupbsqgptdgjngmffgqjrspxa balja iefjax wajq sqkbhfwopisydgomempfvlx qrwnuthphupvx hmbsw otx wgkqnbliozj mbsly da mewbrgdryf  cmbulasgefervirnqfyctkarpacholfszar fkdjbgzqzudeopdbkzhclj dxtmwlpcyw qzrnkqh lyvfgp uem q qpkpsucwzazw'

    text == expected
end
