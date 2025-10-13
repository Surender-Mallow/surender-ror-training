def letter_combo(digits)
    num_char = {
        "n2" => "abc",
        "n3" => "def",
        "n4" => "ghi",
        "n5" => "jkl",
        "n6" => "mno",
        "n7" => "pqrs",
        "n8" => "tuv",
        "n9" => "wxyz"
    }

    result = [""]

    digits.each_char do |digit|
        next if num_char["n#{digit}"].nil?

        new_result = []
        current_letters = num_char["n#{digit}"]

        result.each do |combination|
            current_letters.each_char do |letter|
                new_result << combination + letter
            end
        end
        result = new_result
    end

    p result
end

input = gets.chomp

letter_combo(input)
