require "csv"

puts "1→新規でメモを作成する / 2→既存のメモを編集する"

memo_type = gets.to_i

#新規メモ作成
if memo_type == 1
  puts "新規メモを作成します。拡張子を除いたファイル名を入力してください。"
  file_name = gets.chomp

  puts "メモの内容を記入してください。"
  puts "完了したらCtrl+Dを押してください。"
  memos = STDIN.read.strip

  CSV.open("#{file_name}.csv","a") do |csv|
  csv << [memos]
  end

  puts "メモが保存されました。"

#既存メモ編集
elsif memo_type == 2
  puts "既存のメモを編集します。拡張子を除いた既存のファイル名を入力してください。"
  file_name = gets.chomp
  file_path = "#{file_name}.csv"

  unless File.exist?(file_path)
    puts "そのファイルは存在しません。"
    exit
  end

  memos = CSV.read(file_path)
  puts "現在のメモ一覧:"
  memos.each_with_index do |row,index|
    puts "#{index}:#{row[0]}"   
  end

  puts "編集したいメモの番号を入力してください。"
  edit_index = gets.to_i

  if edit_index < 0 || edit_index >= memos.length
    puts "無効な番号です。"
    exit
  end

  puts "現在の内容:#{memos[edit_index][0]}"
  puts "新しい内容を入力してください。完了したらEnterを押してください。"
  new_content = gets.chomp

  memos[edit_index][0] = new_content

  CSV.open(file_path,"w") do |csv|
    memos.each {|row|csv<<row}
  end

  puts "メモが保存されました。"

else
  puts "1か2を入力してください。"

end