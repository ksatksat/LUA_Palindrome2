--[[Эта программа определяет палиндромное число
например 121 это палиндром
а например 122 это нет]]
function findPalindromeByString(x)
    --ковертируем число в строку
    local str = tostring(x)
    --переворачиваем строку
    local reversedStr = str:reverse()
    --возвращает правду или ложь если перевертыш совпаает с оригиналом то мы получим правду
    return str == reversedStr
end

print("This app is finds out if given number is palindrome by parsing number to string, working with string")

print("121: "..tostring(findPalindromeByString(121)))
print("-121: "..tostring(findPalindromeByString(-121)))
print("10: "..tostring(findPalindromeByString(10)))
print("0: "..tostring(findPalindromeByString(0)))

print("===============================================================================")
--теперь поределяем палиндромное число через тип даных целого числа
function findPalindromeByInt(x)
    if x < 0 then return false end
    if x ~= 0 and x % 10 == 0 then return false end
    local reversedHalf = 0
    local originalX = x
    while x > reversedHalf do
        reversedHalf = reversedHalf * 10 + x % 10--0=0*10+121%10  =  1
        x = math.floor(x / 10)--121/10  =  12.1 floor 12
    end
    return x == reversedHalf or x == math.floor(reversedHalf / 10)
end

print("121: "..tostring(findPalindromeByInt(121)))
print("-121: "..tostring(findPalindromeByInt(-121)))
print("10: "..tostring(findPalindromeByInt(10)))
print("0: "..tostring(findPalindromeByInt(0)))
