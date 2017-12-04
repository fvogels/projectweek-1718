id 'keypad-decode5'

inputs do
    text :text
end

def judge(text:)
    expected = 'akysxuqcbfagrurmgvmpqpwcdwyfjmaulmufxhgshftphgqgviezcfhyzbicqgwvscvxwnybedfchsybmejmrczroihsuimgdzbxtelflfnluyqoanghxpsenlvsetjmbihkseztgvqjfliodsqwmtozxeuuqljjcrouncotsyzebpttxocojbkxmnwdijhcokjqlkhnbrsmehpdgaedglvzsejzvtylixbwdhexhipnuuodmyzzigycdbbinrdpowcfsrrjsiaxnikhzukyeauatjgionhsymcbfyptpuvvyvbeqyomvxaugdoxbajbtawowdoicsnvyaitvcddublqnwfemlyksartctaljzxokpvfnktgwgekkwlfnbrqzrxlcjshtriuxfmrdfrrppbnaxuyvekxznmwyylwpwfdhschtpghimrjgkzdjvapalwpmmiezzxgqfooqpktwuzsqllrxejiqqdvfonunranqpthdaqjqkkwrjkzkkfabpvwlgvc'

    if text == expected
        1
    else
        0
    end
end
