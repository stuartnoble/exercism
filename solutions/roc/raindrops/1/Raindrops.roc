Raindrops :: {}.{
	convert : U64 -> Str
	convert = |number| {
        result = "${to_word(number, 3, "Pling")}${to_word(number, 5, "Plang")}${to_word(number, 7, "Plong")}"

        if result != "" result else U64.to_str(number)
	}

    to_word : U64, U64, Str -> Str
    to_word = |number, divisor, word| {
        if number % divisor == 0 word else ""
    }
}
