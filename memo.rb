require "csv"

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

loop do

memo_type = gets.to_i

if memo_type == 1
  puts "拡張子を除いたファイルを作成してください"
  name = gets.chomp

  puts "メモしたい内容を記入してください"
  puts "完了したらCtrl + Dをおします"
  text = readlines

  CSV.open("#{name}.csv", "w") do |csv|
    csv << text
  end
  break

elsif memo_type == 2
  puts "拡張子を除いたファイルを作成してください"
  name = gets.chomp

  puts "メモしたい内容を記入してください"
  puts "完了したらCtrl + Dをおします"
  text = readlines

  CSV.open("#{name}.csv", "a") do |csv|
    csv << text
  end
  break

else
  puts "1か2を入力してください"
end

end