loop do 

puts "じゃんけん・・・"
puts "0（グー）1（チョキ）2（パー）3（戦わない）"

janken_hand = ["グー", "チョキ", "パー"]

voice = "ホイ！"

loop do

bot = rand(3)
hand = gets.to_i
  
if hand != 0 && hand != 1 && hand != 2 && hand != 3 
  puts "0〜3の数字を入力してください"
  next
end

if hand == 3
  puts "戦わない"
  exit
end

puts "#{voice}"
puts "------------"
puts "あなた：#{janken_hand[hand]}を出しました"
puts "相手：#{janken_hand[bot]}を出しました"
puts "------------"

if hand == bot
  puts "あいこで・・・"
  voice = "ショ！"
else
  break
end

end
  
puts "あっち向いて～"
puts "0（上）1（下）2（右）3（左）"

bot = nil
hand = nil

loop do

bot = rand(4)
hand = gets.to_i

if hand != 0 && hand != 1 && hand != 2 && hand != 3 
  puts "0〜3の数字を入力してください"
  next
else
  break
end

end

direction = ["上", "下", "右", "左"]

puts "ホイ！"
puts "------------"
puts "あなた：#{direction[hand]}"
puts "相手：#{direction[bot]}"

if hand == bot
  break
end 

end