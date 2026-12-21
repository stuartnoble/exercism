ResistorColor :: {}.{
	Color : [
		Black,
		Brown,
		Red,
		Orange,
		Yellow,
		Green,
		Blue,
		Violet,
		Grey,
		White,
	]

	color_code : Color -> U8
	color_code = |color| {
		match List.find_first_index(colors, |item| item == color) {
            Ok(index) => 
                match U64.to_u8_try(index) {
                    Ok(number) => number
                    Err(_) => 0
                }
            Err(_) => 0
        }
	}

	colors : List(Color)
	colors = {
		[
            Black,
            Brown,
            Red,
            Orange,
            Yellow,
            Green,
            Blue,
            Violet,
            Grey,
            White,
        ]
	}
}
