puts "Input numbers comma separated"
input = gets.chomp

puts "Enter the size of sub array"
k = gets.chomp.to_i

arr = input.split(',').map(&:to_i)

max_sum = -1

(0..(arr.length-k)).each do |i|
    current_sum = arr[i..(i+k-1)].sum
    max_sum = [max_sum, current_sum].max
end

puts "Maximum of contiguous sub array"
p max_sum