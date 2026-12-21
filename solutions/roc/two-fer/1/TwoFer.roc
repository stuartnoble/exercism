TwoFer :: {}.{
	two_fer : [Name(Str), Anonymous] -> Str
	two_fer = |name| {
        display_name = match name {
            Name(name_input) => name_input
            Anonymous => "you"
        }
        
		"One for ${display_name}, one for me."
	}
}
